"""Encode the guarded ARM64 call sites used by this build."""
import sys
from pathlib import Path


def address_symbols(path):
    result = {}
    for line in path.read_text().splitlines():
        address, _, name = line.split()
        result[name] = int(address, 16)
    return result


work = Path(sys.argv[1])
symbols = address_symbols(work / "schedule.sym")
# Branches target existing paths where possible. The shared Dart subscription
# API and ScheduleRequest serializer are deliberately outside this table.
branches = (
    (0x911e54, 0xd2800080, "sync_title_length", False),
    (0xcca1c8, 0xb8013041, "dialog_context", False),
    (0xcca2b0, 0xf9403f70, "dialog_labels", False),
    (0xcca158, 0xf85f83a0, "dialog_cancel", False),
    (0xcca7fc, 0xb8013040, "begin_save", False),
    (0xccb3b8, 0xb8013061, "copy_save_token", False),
    (0xccb214, 0xb8413020, "save_request_failed", False),
    (0xcca20c, 0x36200700, "back_compare", False),
    (0xccb4b4, 0xb8423003, "after_refresh", False),
    (0xd0095c, 0x372008a2, "phone_switch", False),
    (0xd022a0, 0x37200741, "phone_switch_semantics", False),
    (0xcf1c58, 0xb840b041, "select_label", False),
    (0xcca3b8, 0x940000a7, "eligibility", False),
    (0xcfef90, 0xb8423001, "list_empty", False),
    (0xcff720, 0xaa0003e1, "list_rows", False),
    (0x9a58e4, 0xb8423005, "lookup_rows", False),
    (0xd026ac, 0xb8423024, "navigation_rows", False),
    (0x9a592c, 0xf85f03a0, "editor_loaded", False),
    (0xd00234, 0xf85e83a0, "row_icon", False),
    (0xcca75c, 0x94000018, "commit_schedule", True),
    (0xcee8b4, 0x9400000c, "delete_schedule", True),
    (0xcca870, 0xb8427043, "convert_create", False),
    (0xceeac8, 0xb840f040, "deleted_cloud", False),
    (0xd029fc, 0x94000012, "toggle_row", True),
    (0xd02c74, 0xb802b023, "toggled_cloud", False),
    (0xa3f4d0, 0x36200120, "redraw_list", False),
    (0xaaedc8, 0xf85f83a0, "schedule_open", False),
    (0xcefa28, 0xb840f061, "checkbox_read", False),
    (0xcf0288, 0x9400000a, "checkbox_write", True),
    (0xcf0c00, 0x97e5d742, 0xcf0c48, False),
    (0xcf0c98, 0x97e5d71c, 0xcf0d74, False),
    (0xcf0ee0, 0x97e5d68a, 0xcf0f24, False),
    (0xcf0f68, 0x97e5d668, "section_expanded", False),
    (0xcf1030, 0x97e5d636, 0xcf1074, False),
    (0xcf1138, 0x97e5d5f4, 0xcf1180, False),
    (0xcf121c, 0x97e5d5bb, 0xcf1260, False),
    (0xcf1a88, 0xb840b020, "select_read", False),
    (0xcf1e4c, 0x9400000a, "select_write", True),
    (0xcca710, 0x910082d0, "save_gate", False),
    (0xccb34c, 0xb840f020, "save_complete", False),
)
edits = [(0xcf0e64, 0x910082d0, 0x9100c2d0)]  # isPlusFeature=false on this local section.
# A third Context variable holds the save token across both Future callbacks.
edits.extend((site, 0xd2800041, 0xd2800061) for site in (0xcca7e0,0xccb39c,0xcca1ac))
if '--geofence' in sys.argv:
    branches += (
        (0xcec15c, 0x36200360, 0xcec1c8, False), # no local Plus redirect
        (0xcec21c, 0x36200800, "geo_mode", False),
        (0xcec398, 0xaa0403e3, "geo_read", False),
        (0xced270, 0xb800f041, "geo_change", False),
        (0xced4ac, 0x97ffffdb, "geo_mutate", True),
        (0xced2a0, 0xf85f83a0, "geo_save", False),
        (0xa8b00c, 0xf85e03a1, "geo_result", False),
    )
    edits.extend([(0xcebc30,0xd2800041,0xd2800061), # per-section Context
                  (0xcec4a0,0x910082d0,0x9100c2d0), # only the CR title
                  (0xa8b004,0xf81f03a1,0xd503201f)]) # retain event across await
for site, expected, name, link in branches:
    destination = symbols[name] if isinstance(name, str) else name
    distance = destination - site
    assert distance % 4 == 0 and -(1 << 27) <= distance < (1 << 27)
    branch = (0x94000000 if link else 0x14000000) | ((distance >> 2) & 0x3ffffff)
    edits.append((site, expected, branch))

def integer(value):
    return str(value - (1 << 32) if value >= (1 << 31) else value)

source = ["package app.sensibo.morphe.schedule", "internal val scheduleEdits = arrayOf("]
source.extend(f"    Triple({site:#x}, {integer(old)}, {integer(new)})," for site, old, new in edits)
source.append(")\n")
(work / "ScheduleEdits.kt").write_text("\n".join(source))
