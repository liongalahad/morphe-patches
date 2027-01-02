"""Exercise the actual patched ARM64 checkbox read/write hooks with a fake local JNI callback."""
import argparse
import struct
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "test"))
import verify_gap as native
from unicorn import UC_HOOK_CODE
from unicorn.arm64_const import (
    UC_ARM64_REG_LR, UC_ARM64_REG_PC, UC_ARM64_REG_SP, UC_ARM64_REG_X0, UC_ARM64_REG_X1,
    UC_ARM64_REG_X2, UC_ARM64_REG_X3, UC_ARM64_REG_X4, UC_ARM64_REG_X15, UC_ARM64_REG_X19, UC_ARM64_REG_X29,
)

READ = 0xCC7620
WRITE = 0xCC79A4
POWER = 0xAC6278
REPAINT = 0x93C68C
BLOC = native.MANAGER
CONTEXT = native.OPPOSITE
DART_SP = native.FP - 0x80
NATIVE_SP = native.STACK + 0x2300
BRIDGE_DATA = 0xEE0000
CALLBACK = native.TRAMPOLINE + 0x20


def run(binary, instruction, checked, native_ready, expected_operation=None):
    uc = native.make_emulator(binary, None, False, False, 20.0)
    uc.mem_map(BRIDGE_DATA, 0x4000)
    uc.mem_write(CALLBACK, struct.pack("<I", 0xD65F03C0))
    native.object_int(uc, BLOC + 0x23, native.DEVICE)
    native.object_int(uc, native.DEVICE + 0x8F, native.UNIT)
    native.object_int(uc, native.UNIT - 1, 94 << 12)
    native.object_int(uc, native.UNIT + 7, 16)
    uc.mem_write(native.UNIT + 15, b"abc123XY")
    native.memory_long(uc, native.FP + 16, native.TRUE if checked else native.FALSE)
    if native_ready:
        native.memory_long(uc, BRIDGE_DATA + 0x80, CALLBACK)
    uc.reg_write(UC_ARM64_REG_X1, BLOC if instruction == READ else native.DEVICE)
    uc.reg_write(UC_ARM64_REG_SP, NATIVE_SP)

    called = []
    def callback(emulator, _address, _size, _value):
        pointer = emulator.reg_read(UC_ARM64_REG_X0)
        length = emulator.reg_read(UC_ARM64_REG_X1)
        assert emulator.mem_read(pointer, length) == b"abc123XY"
        operation = emulator.reg_read(UC_ARM64_REG_X2)
        called.append(operation)
        emulator.reg_write(UC_ARM64_REG_X0, int(checked))
        emulator.reg_write(UC_ARM64_REG_X15, 123)
        assert emulator.reg_read(UC_ARM64_REG_SP) < DART_SP

    uc.hook_add(UC_HOOK_CODE, callback, begin=CALLBACK, end=CALLBACK)
    uc.emu_start(instruction, instruction + 4, count=300)
    assert uc.reg_read(UC_ARM64_REG_PC) == instruction + 4
    assert uc.reg_read(UC_ARM64_REG_SP) == NATIVE_SP
    assert uc.reg_read(UC_ARM64_REG_X15) == DART_SP
    assert uc.reg_read(UC_ARM64_REG_X29) == native.FP
    assert uc.reg_read(UC_ARM64_REG_X0) == (native.TRUE if checked and native_ready else native.FALSE)
    assert called == ([] if expected_operation is None else [expected_operation])


def run_manual_success(binary, native_ready):
    uc = native.make_emulator(binary, None, False, False, 20.0)
    uc.mem_map(BRIDGE_DATA, 0x4000)
    uc.mem_write(CALLBACK, struct.pack("<I", 0xD65F03C0))
    state, widget, bloc = native.OPPOSITE, native.MAXIMUM, native.MANAGER
    native.object_int(uc, state + 0xB, widget)
    native.object_int(uc, widget + 0xB, bloc)
    native.object_int(uc, bloc + 0x1F, native.DEVICE)
    native.object_int(uc, native.DEVICE + 0x8F, native.UNIT)
    native.object_int(uc, native.UNIT - 1, 94 << 12)
    native.object_int(uc, native.UNIT + 7, 16)
    uc.mem_write(native.UNIT + 15, b"abc123XY")
    if native_ready:
        native.memory_long(uc, BRIDGE_DATA + 0x80, CALLBACK)

    args = {
        UC_ARM64_REG_X0: 0x111, UC_ARM64_REG_X1: state, UC_ARM64_REG_X2: 0x222,
        UC_ARM64_REG_X3: 0x333, UC_ARM64_REG_X4: 0x444,
    }
    for register, value in args.items():
        uc.reg_write(register, value)
    uc.reg_write(UC_ARM64_REG_SP, NATIVE_SP)
    calls = []

    def callback(emulator, _address, _size, _value):
        assert emulator.mem_read(emulator.reg_read(UC_ARM64_REG_X0), 8) == b"abc123XY"
        assert emulator.reg_read(UC_ARM64_REG_X1) == 8
        assert emulator.reg_read(UC_ARM64_REG_X2) == 3
        calls.append(3)
        for register in args:
            emulator.reg_write(register, 0)
        emulator.reg_write(UC_ARM64_REG_X15, 0x1234)

    uc.hook_add(UC_HOOK_CODE, callback, begin=CALLBACK, end=CALLBACK)
    uc.emu_start(POWER, REPAINT, count=400)
    assert uc.reg_read(UC_ARM64_REG_PC) == REPAINT
    assert uc.reg_read(UC_ARM64_REG_LR) == POWER + 4
    assert uc.reg_read(UC_ARM64_REG_SP) == NATIVE_SP
    assert uc.reg_read(UC_ARM64_REG_X15) == DART_SP
    assert uc.reg_read(UC_ARM64_REG_X29) == native.FP
    assert all(uc.reg_read(register) == value for register, value in args.items())
    assert calls == ([3] if native_ready else [])


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("gap_only_apk")
    parser.add_argument("combined_apk")
    args = parser.parse_args()
    previous = native.read_library(args.gap_only_apk)
    patched = native.read_library(args.combined_apk)
    assert len(previous) == len(patched)
    code_end = native.TEXT_BASE + struct.unpack_from("<Q", patched, 0xD0)[0]
    assert 0xED7000 < code_end < 0xEE0000
    ranges = ((0xD0, 0xE0), (0x110, 0x118), (POWER, POWER + 4), (0xCC7620, 0xCC7624),
              (0xCC79A4, 0xCC79AC), (0xCC7A4C, 0xCC7A54), (0xED7000, code_end))
    start = 0
    for left, right in ranges:
        assert previous[start:left] == patched[start:left]
        assert previous[left:right] != patched[left:right]
        start = right
    assert previous[start:] == patched[start:]
    assert struct.unpack_from("<I", patched, 0xCC79A8)[0] == 0xD503201F
    assert struct.unpack_from("<II", patched, 0xCC7A4C) == (0xAA1603E0, 0xD65F03C0)
    run(patched, READ, False, False)
    run(patched, READ, True, True, 0)
    run(patched, READ, False, True, 0)
    run(patched, WRITE, True, False)
    run(patched, WRITE, True, True, 2)
    run(patched, WRITE, False, True, 1)
    run_manual_success(patched, True)
    run_manual_success(patched, False)
    print("Six checkbox and two manual-success hook fixtures passed. All gap edits are preserved.")


if __name__ == "__main__":
    main()
