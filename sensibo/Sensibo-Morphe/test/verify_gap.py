"""Run the installed APK's original and patched ARM64 instructions in Unicorn."""

import argparse
import math
import struct
import zipfile

from unicorn import UC_ARCH_ARM64, UC_HOOK_CODE, UC_MODE_ARM, Uc
from unicorn.arm64_const import (
    UC_ARM64_REG_D0, UC_ARM64_REG_D1, UC_ARM64_REG_D2, UC_ARM64_REG_NZCV,
    UC_ARM64_REG_PC, UC_ARM64_REG_X0, UC_ARM64_REG_X1, UC_ARM64_REG_X2,
    UC_ARM64_REG_X3, UC_ARM64_REG_X4, UC_ARM64_REG_X15,
    UC_ARM64_REG_X16, UC_ARM64_REG_X17, UC_ARM64_REG_X19, UC_ARM64_REG_X21,
    UC_ARM64_REG_X22, UC_ARM64_REG_X26, UC_ARM64_REG_X27, UC_ARM64_REG_X28,
    UC_ARM64_REG_X29, UC_ARM64_REG_X30,
)

LIBRARY = "lib/arm64-v8a/libapp.so"
TEXT_BASE = 0x5A0000
TEXT_END = 0xED61D0
NEXT_SEGMENT = 0xEE0000
HEAP = 0x100000000
THREAD = 0x100000
POOL = 0x200000
STACK = 0x300000
TRAMPOLINE = 0x400000
NULL = HEAP + 0x101
TRUE = NULL + 0x20
FALSE = NULL + 0x30
MANAGER = HEAP + 0x201
DEVICE = HEAP + 0x301
UNIT = HEAP + 0x401
OPPOSITE = HEAP + 0x501
MAXIMUM = HEAP + 0x601
TEMPERATURE_MODE = HEAP + 0x701
HUMIDITY_MODE = HEAP + 0x801
FP = STACK + 0xC00


def bits(value):
    return struct.unpack("<Q", struct.pack("<d", value))[0]


def float_value(uc, register):
    return struct.unpack("<d", struct.pack("<Q", uc.reg_read(register)))[0]


def object_int(uc, address, value):
    uc.mem_write(address, struct.pack("<I", value & 0xFFFFFFFF))


def memory_long(uc, address, value):
    uc.mem_write(address, struct.pack("<Q", value))


def make_emulator(binary, unit, humidity, whole, opposite):
    uc = Uc(UC_ARCH_ARM64, UC_MODE_ARM)
    uc.mem_map(TEXT_BASE, NEXT_SEGMENT - TEXT_BASE)
    uc.mem_write(TEXT_BASE, binary[TEXT_BASE:NEXT_SEGMENT])
    for address, length in (
        (HEAP, 0x1000), (THREAD, 0x1000), (POOL, 0x50000),
        (STACK, 0x4000), (TRAMPOLINE, 0x1000),
    ):
        uc.mem_map(address, length)

    memory_long(uc, POOL + 0x30C90, HUMIDITY_MODE)
    memory_long(uc, THREAD + 0x90, HEAP + 0x901)
    memory_long(uc, THREAD + 0x6A0, STACK + 0x3000)
    memory_long(uc, THREAD + 0x768, TRAMPOLINE)
    memory_long(uc, THREAD + 0x770, TRAMPOLINE + 4)
    uc.mem_write(TRAMPOLINE, struct.pack("<II", 0xD65F03C0, 0xD65F03C0))

    def round_whole(emulator, address, _size, _user_data):
        method = math.floor if address == TRAMPOLINE else math.ceil
        emulator.reg_write(UC_ARM64_REG_D0, bits(method(float_value(emulator, UC_ARM64_REG_D0))))

    uc.hook_add(UC_HOOK_CODE, round_whole, begin=TRAMPOLINE, end=TRAMPOLINE + 4)
    object_int(uc, MANAGER + 15, HUMIDITY_MODE if humidity else TEMPERATURE_MODE)
    object_int(uc, MANAGER + 7, DEVICE)
    object_int(uc, DEVICE + 31, NULL if unit is None else UNIT)
    if unit is not None:
        two_byte = any(ord(c) > 255 for c in unit)
        object_int(uc, UNIT - 1, (95 if two_byte else 94) << 12)
        object_int(uc, UNIT + 7, len(unit) * 2)
        uc.mem_write(UNIT + 15, unit.encode("utf-16-le" if two_byte else "latin-1"))
    memory_long(uc, OPPOSITE + 7, bits(opposite))
    memory_long(uc, MAXIMUM + 7, bits(80.0))
    memory_long(uc, FP - 8, TRUE if whole else FALSE)
    memory_long(uc, FP - 16, MANAGER)
    memory_long(uc, FP - 32, MAXIMUM)
    memory_long(uc, FP - 48, bits(10.0))
    for register, value in (
        (UC_ARM64_REG_X0, OPPOSITE), (UC_ARM64_REG_X1, TRUE),
        (UC_ARM64_REG_X15, FP - 0x80), (UC_ARM64_REG_X16, 0x1234),
        (UC_ARM64_REG_X17, 0x4321), (UC_ARM64_REG_X21, 0),
        (UC_ARM64_REG_X22, NULL), (UC_ARM64_REG_X26, THREAD),
        (UC_ARM64_REG_X27, POOL), (UC_ARM64_REG_X28, HEAP >> 32),
        (UC_ARM64_REG_X29, FP), (UC_ARM64_REG_NZCV, 0xA0000000),
    ):
        uc.reg_write(register, value)
    return uc


def allowed_bound(binary, unit, humidity, whole, high, opposite):
    uc = make_emulator(binary, unit, humidity, whole, opposite)
    memory_long(uc, FP - 24, TRUE if high else FALSE)
    uc.emu_start(0xC0F530, 0xC0F63C, count=500)
    return float_value(uc, UC_ARM64_REG_D2 if high else UC_ARM64_REG_D1)


def adjusted_bound(binary, unit, humidity, whole, high):
    uc = make_emulator(binary, unit, humidity, whole, 12.0 if high else 25.0)
    uc.reg_write(UC_ARM64_REG_D0, bits(20.0))
    if high:
        uc.emu_start(0xC0F37C, 0xC0F38C, count=500)
    else:
        uc.emu_start(0xC0F368, 0xC0F38C, count=500)
    for register, expected in (
        (UC_ARM64_REG_X15, FP - 0x80), (UC_ARM64_REG_X16, 0x1234),
        (UC_ARM64_REG_X17, 0x4321), (UC_ARM64_REG_NZCV, 0xA0000000),
    ):
        assert uc.reg_read(register) == expected
    return float_value(uc, UC_ARM64_REG_D0)


def editor_outcome(binary, high, active, current, proposed, opposite):
    """Run the editor with a synthetic device. None revalidates the current action."""
    uc = make_emulator(binary, "Celsius", False, False, opposite)
    current_rule = HEAP + 0xB01
    argument_descriptor = HEAP + 0xC01
    side = TRUE if high else FALSE
    direction = FALSE if high else TRUE
    native_round = TRAMPOLINE + 8
    double_is_nan = TRAMPOLINE + 12
    return_address = TRAMPOLINE + 16

    memory_long(uc, current_rule + 7, bits(current))
    object_int(uc, OPPOSITE + 19, TRUE if active else FALSE)
    memory_long(uc, POOL + 0x6078, bits(0.1))
    memory_long(uc, POOL + 0x7E8, argument_descriptor)
    memory_long(uc, POOL + 0x4C708, HEAP + 0xD01)
    memory_long(uc, POOL + 0x4C710, argument_descriptor)
    memory_long(uc, THREAD + 0x60, HEAP + 0xA00)
    memory_long(uc, THREAD + 0x68, current_rule - 1)
    memory_long(uc, THREAD + 0x780, native_round)
    uc.mem_write(native_round, struct.pack("<II", 0xD65F03C0, 0xD65F03C0))

    # Double.clamp dispatches compareTo and isNaN for its boxed doubles.
    double_class = 62
    memory_long(uc, OPPOSITE - 1, double_class << 12)
    memory_long(uc, MAXIMUM - 1, double_class << 12)
    dispatch_base = 0x2000000
    dispatch = dispatch_base + 0x8000
    uc.mem_map(dispatch_base, 0xC0000)
    uc.reg_write(UC_ARM64_REG_X21, dispatch)
    memory_long(uc, dispatch + 8 * (0x15BEC + double_class), 0x6F8E48)
    memory_long(uc, dispatch + 8 * (-0xFD0 + double_class), double_is_nan)

    def runtime_helper(emulator, address, _size, _user_data):
        if address == native_round:
            value = float_value(emulator, UC_ARM64_REG_D0)
            rounded = math.copysign(math.floor(abs(value) + 0.5), value)
            emulator.reg_write(UC_ARM64_REG_D0, bits(rounded))
        else:
            stack_pointer = emulator.reg_read(UC_ARM64_REG_X15)
            receiver, = struct.unpack("<Q", emulator.mem_read(stack_pointer, 8))
            value, = struct.unpack("<d", emulator.mem_read(receiver + 7, 8))
            emulator.reg_write(UC_ARM64_REG_X0, TRUE if math.isnan(value) else FALSE)

    uc.hook_add(UC_HOOK_CODE, runtime_helper, begin=native_round, end=double_is_nan)

    def device_fixture(emulator, address, _size, _user_data):
        if address == 0xA05984:  # ClimateReactManager.rule
            same_side = emulator.reg_read(UC_ARM64_REG_X2) == side
            emulator.reg_write(UC_ARM64_REG_X0, current_rule if same_side else OPPOSITE)
        elif address == 0xA9D67C:  # ClimateReactManager.get:scale
            emulator.reg_write(UC_ARM64_REG_X0, MANAGER)
        elif address == 0xA9BA74:  # ClimateReactScale.get:min
            emulator.reg_write(UC_ARM64_REG_D0, bits(10.0))
        else:  # Array.get:last
            emulator.reg_write(UC_ARM64_REG_X0, MAXIMUM)
        emulator.reg_write(UC_ARM64_REG_PC, emulator.reg_read(UC_ARM64_REG_X30))

    for site in (0xA05984, 0xA9D67C, 0xA9BA74, 0x72B458):
        uc.hook_add(UC_HOOK_CODE, device_fixture, begin=site, end=site)

    if proposed is None:
        # Resume setAction at its threshold revalidation after editing the action.
        can_step = None
        uc.reg_write(UC_ARM64_REG_X15, FP - 0x48)
        memory_long(uc, FP + 8, return_address)
        memory_long(uc, FP - 8, MANAGER)
        memory_long(uc, FP - 24, side)
        memory_long(uc, FP - 40, FALSE)
        memory_long(uc, FP - 48, current_rule)
        uc.emu_start(0xC1496C, return_address, count=1500)
    else:
        uc.reg_write(UC_ARM64_REG_X1, MANAGER)
        uc.reg_write(UC_ARM64_REG_X2, side)
        uc.reg_write(UC_ARM64_REG_X3, direction)
        uc.reg_write(UC_ARM64_REG_X30, return_address)
        uc.emu_start(0xC0F850, return_address, count=1500)  # canStep
        assert uc.reg_read(UC_ARM64_REG_PC) == return_address
        button = uc.reg_read(UC_ARM64_REG_X0)
        assert button in (TRUE, FALSE)
        can_step = button == TRUE

        # Force setLimit even when canStep blocks the edit to check the write-time clamp.
        uc.reg_write(UC_ARM64_REG_X1, MANAGER)
        uc.reg_write(UC_ARM64_REG_X2, side)
        uc.reg_write(UC_ARM64_REG_X4, argument_descriptor)
        uc.reg_write(UC_ARM64_REG_D0, bits(proposed))
        uc.reg_write(UC_ARM64_REG_X30, return_address)
        uc.emu_start(0xC0F294, return_address, count=1500)

    assert uc.reg_read(UC_ARM64_REG_PC) == return_address
    changed, = struct.unpack("<d", uc.mem_read(current_rule + 7, 8))
    other, = struct.unpack("<d", uc.mem_read(OPPOSITE + 7, 8))
    return can_step, changed, other


def verify_editor_boundary(original, patched):
    cases = (
        # Side, opposite active, current, proposed, opposite, stock, patched.
        (True, True, 24.6, 24.5, 24.0, (False, 25.0, 24.0), (True, 24.5, 24.0)),
        (True, True, 24.5, 24.4, 24.0, (False, 25.0, 24.0), (False, 24.5, 24.0)),
        (False, True, 23.9, 24.0, 24.5, (False, 23.5, 24.5), (True, 24.0, 24.5)),
        (False, True, 23.9, 24.0, 24.4, (False, 23.4, 24.4), (False, 23.9, 24.4)),
        (True, False, 24.6, 24.5, 24.0, (True, 24.5, 23.5), (True, 24.5, 24.0)),
        (True, False, 24.5, 24.4, 24.0, (True, 24.4, 23.4), (True, 24.4, 23.9)),
        (False, False, 23.9, 24.0, 24.5, (True, 24.0, 25.0), (True, 24.0, 24.5)),
        (False, False, 23.9, 24.0, 24.4, (True, 24.0, 25.0), (True, 24.0, 24.5)),
        # Editing an action revalidates an existing exact half-degree pair.
        (True, True, 24.5, None, 24.0, (None, 25.0, 24.0), (None, 24.5, 24.0)),
        (False, True, 24.0, None, 24.5, (None, 23.5, 24.5), (None, 24.0, 24.5)),
        (True, False, 24.5, None, 24.0, (None, 24.5, 23.5), (None, 24.5, 24.0)),
        (False, False, 24.0, None, 24.5, (None, 24.0, 25.0), (None, 24.0, 24.5)),
    )
    for *inputs, stock_expected, patched_expected in cases:
        stock_outcome = editor_outcome(original, *inputs)
        patched_outcome = editor_outcome(patched, *inputs)
        assert stock_outcome == stock_expected, (inputs, stock_outcome)
        assert patched_outcome == patched_expected, (inputs, patched_outcome)
    return len(cases) * 2


def read_library(path):
    with zipfile.ZipFile(path) as archive:
        return archive.read(LIBRARY)


def verify_mutations(original, patched):
    assert len(original) == len(patched)
    size, mem_size = struct.unpack_from("<QQ", patched, 0xD0)
    executable_end = TEXT_BASE + size
    assert size == mem_size and TEXT_END < executable_end < NEXT_SEGMENT
    hooks = (0xC0F368, 0xC0F37C, 0xC0F588, 0xC0F614)
    expected = ((0xD0, 0xE0), *((p, p + 4) for p in hooks), (TEXT_END, executable_end))
    start = 0
    for left, right in expected:
        assert original[start:left] == patched[start:left], hex(start)
        assert original[left:right] != patched[left:right], hex(left)
        start = right
    assert original[start:] == patched[start:]
    for address in hooks:
        instruction, = struct.unpack_from("<I", patched, address)
        assert instruction >> 26 == 5
        offset = instruction & 0x3FFFFFF
        if offset >> 25:
            offset -= 0x4000000
        assert TEXT_END <= address + offset * 4 < executable_end


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("original_arm64_apk")
    parser.add_argument("patched_apk")
    args = parser.parse_args()
    original = read_library(args.original_arm64_apk)
    patched = read_library(args.patched_apk)
    verify_mutations(original, patched)

    cases = (
        ("Celsius", False, False, 0.5),
        ("c", False, False, 0.5),
        (None, False, False, 0.5),
        ("Celsius ☀", False, False, 0.5),
        ("Celsius", False, True, 1.0),
        ("Fahranheit", False, False, 1.0),
        ("fahrenheit", False, False, 1.0),
        ("Fahrenheit", False, True, 1.0),
        ("Celsius", True, False, 1.0),
        ("Celsius", True, True, 1.0),
        ("", False, False, 1.0),
        ("unknown", False, False, 1.0),
    )
    for unit, humidity, whole, gap in cases:
        for high in (False, True):
            sign = 1 if high else -1
            assert allowed_bound(original, unit, humidity, whole, high, 20.0) == 20.0 + sign
            assert allowed_bound(patched, unit, humidity, whole, high, 20.0) == 20.0 + sign * gap
            assert adjusted_bound(original, unit, humidity, whole, high) == 20.0 + sign
            assert adjusted_bound(patched, unit, humidity, whole, high) == 20.0 + sign * gap
    editor_checks = verify_editor_boundary(original, patched)
    print(f"Passed {len(cases) * 8} ARM64 bound checks and {editor_checks} editor cases.")
    print("Verified the ELF changes.")


if __name__ == "__main__":
    main()
