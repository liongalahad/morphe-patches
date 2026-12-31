"""Run the ARM64 native key handoff against an in-memory synthetic Dart string."""
import struct
import sys
from zipfile import ZipFile

from unicorn import Uc, UC_ARCH_ARM64, UC_HOOK_CODE, UC_MODE_ARM
from unicorn.arm64_const import (
    UC_ARM64_REG_SP, UC_ARM64_REG_X0, UC_ARM64_REG_X1,
    UC_ARM64_REG_X15, UC_ARM64_REG_X22, UC_ARM64_REG_X30,
)

with ZipFile(sys.argv[1]) as apk:
    code = apk.read("lib/arm64-v8a/libapp.so")
    assert "lib/arm64-v8a/libmorphe_sensibo_api_keys.so" in apk.namelist()
for offset, instruction in {
    0x80e49c: 0xf943e760,
    0x80e4a0: 0xd503201f,
    0x632bbc: 0xf943e760,
    0xcaf3e0: 0x9408c008,
    0xedf400: 0x36000300,
}.items():
    assert struct.unpack_from("<I", code, offset)[0] == instruction


def select(value, class_id, ready):
    dart_key = 0x2000001
    stack = 0x2010000
    callback = 0x2030000
    returned = callback + 8
    emulator = Uc(UC_ARCH_ARM64, UC_MODE_ARM)
    emulator.mem_map(0xedf000, 0x3000)
    emulator.mem_map(0x2000000, 0x40000)
    emulator.mem_write(0xedf400, code[0xedf400:0xedf468])
    emulator.mem_write(0xee0090, struct.pack("<Q", callback if ready else 0))
    emulator.mem_write(dart_key - 1, struct.pack("<I", class_id << 12))
    emulator.mem_write(dart_key + 7, struct.pack("<I", len(value) << 1))
    emulator.mem_write(dart_key + 15, value)
    emulator.mem_write(callback, struct.pack("<I", 0xd65f03c0))  # ret
    emulator.reg_write(UC_ARM64_REG_SP, stack)
    emulator.reg_write(UC_ARM64_REG_X15, stack + 4096)
    emulator.reg_write(UC_ARM64_REG_X30, returned)
    emulator.reg_write(UC_ARM64_REG_X0, dart_key)
    emulator.reg_write(UC_ARM64_REG_X22, 0x2008001)
    chosen = []

    def handoff(uc, address, size, user):
        pointer = uc.reg_read(UC_ARM64_REG_X0)
        length = uc.reg_read(UC_ARM64_REG_X1)
        chosen.append(bytes(uc.mem_read(pointer, length)))

    emulator.hook_add(UC_HOOK_CODE, handoff, begin=callback, end=callback)
    emulator.emu_start(0xedf400, returned)
    assert emulator.reg_read(UC_ARM64_REG_SP) == stack
    assert emulator.reg_read(UC_ARM64_REG_X15) == stack + 4096
    assert emulator.reg_read(UC_ARM64_REG_X0) == 0x2008001
    return chosen


assert select(b"synthetic-test-key", 94, True) == [b"synthetic-test-key"]
assert select(b"s" * 512, 94, True) == [b"s" * 512]
assert not select(b"s" * 513, 94, True)
assert not select(b"", 94, True)
assert not select(b"test", 95, True)
assert not select(b"test", 94, False)
print("ARM64 native key-row hook preserves Dart return state and accepts only bounded stock selections.")
