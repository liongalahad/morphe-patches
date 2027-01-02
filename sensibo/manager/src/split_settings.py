"""Separate the existing Morphe Settings edits from the automation table."""
from pathlib import Path
import struct
import sys

source, output = map(Path, sys.argv[1:])
raw = source.read_bytes()
settings = bytearray()
features = bytearray()
offset = 0
while offset < len(raw):
    address, size = struct.unpack_from(">II", raw, offset)
    chunk = raw[offset:offset + 8 + size]
    target = settings if address == 0xd040a4 or 0xed7800 <= address < 0xed9000 else features
    target.extend(chunk)
    offset += len(chunk)
assert offset == len(raw) and len(settings) > 1500
(output / "settings.bin").write_bytes(settings)
(output / "automation.bin").write_bytes(features)
