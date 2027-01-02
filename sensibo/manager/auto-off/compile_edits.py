"""Encode version-checked call sites for the stock Flutter Auto Off screen."""
from pathlib import Path
import sys

work = Path(sys.argv[1])
symbols = {
    parts[2]: int(parts[0], 16)
    for line in (work / "auto-off.sym").read_text().splitlines()
    if len(parts := line.split()) == 3
}
sites = [
    (0xa9add0, 0x94000031, "auto_off_active", True),
    (0xa9ae0c, 0xb8467022, "auto_off_minutes", False),
    (0xcce9f8, 0x94000618, "auto_off_card", True),
    (0xcad064, 0xb840f001, 0xcad100, False),  # Start the stock switch update.
    (0xcad254, 0x372003a3, "auto_off_save", False),
    (0xcad3c0, 0x9404ab2c, 0xcadb84, True),  # Stock local success callback.
    (0xcad3c4, 0xf85f03a3, 0xcad3ec, False),
    (0xcad3e8, 0x9401b67f, 0xcad5dc, True),  # Stock error callback.
]
edits = [
    (0xcaddc8, 0x910082c0, 0x9100c2c0),  # Stock switch title Plus flag.
    (0xccea88, 0x910082de, 0x9100c2de),  # This card's Plus flag.
    (0xcad3bc, 0xf9402364, 0xf90005e0),  # Existing success closure argument.
    (0xcad3dc, 0xf85f83a1, 0xf90005e0),  # Existing failure closure argument.
]
for site, expected, target, link in sites:
    destination = symbols[target] if isinstance(target, str) else target
    distance = destination - site
    assert distance % 4 == 0 and -(1 << 27) <= distance < (1 << 27)
    branch = (0x94000000 if link else 0x14000000) | ((distance >> 2) & 0x3ffffff)
    edits.append((site, expected, branch))
lines = ["package app.sensibo.morphe.schedule", "internal val autoOffEdits = arrayOf("]
lines.extend(f"    Triple({site:#x}, {old:#010x}u.toInt(), {new:#010x}u.toInt())," for site, old, new in edits)
lines.append(")")
(work / "AutoOffEdits.kt").write_text("\n".join(lines) + "\n")
