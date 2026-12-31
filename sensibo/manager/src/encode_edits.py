"""Encode the checked-in ARM64 edit tables for the Morphe runtime."""
import json
from pathlib import Path
import struct
import sys

source, output = map(Path, sys.argv[1:])
for name in ("slider", "automation"):
    edits = json.loads((source / f"{name}.json").read_text(encoding="utf-8"))
    with (output / f"{name}.bin").open("wb") as binary:
        for edit in edits:
            data = bytes.fromhex(edit["data"])
            binary.write(struct.pack(">II", int(edit["offset"], 16), len(data)))
            binary.write(data)
