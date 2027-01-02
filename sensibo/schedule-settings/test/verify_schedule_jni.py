"""Verify block model identity and native stack preservation on the schedule adapter."""
import struct
import sys

from unicorn import UC_ARCH_ARM64, UC_HOOK_CODE, UC_MODE_ARM, Uc
from unicorn.arm64_const import (
    UC_ARM64_REG_LR, UC_ARM64_REG_PC, UC_ARM64_REG_SP, UC_ARM64_REG_X0,
    UC_ARM64_REG_X1, UC_ARM64_REG_X2, UC_ARM64_REG_X15, UC_ARM64_REG_X22,
    UC_ARM64_REG_X26, UC_ARM64_REG_X28,
)

CODE = 0xED9000
DATA = 0xEE0000
CALLBACK = 0x400000
MANAGED = 0x310000
NATIVE = 0x308000
THREAD = 0x210000
HEAP = 0x100000000
NULL = HEAP + 1
BLOC, DEVICE, MODEL, DEVICE_ID, SCHEDULE_ID = (HEAP + i for i in (0x201, 0x301, 0x401, 0x501, 0x601))


def verify(code, schedule, setup, accepts, expected):
    uc = Uc(UC_ARCH_ARM64, UC_MODE_ARM)
    for address, size in ((CODE, (len(code)+4095)&~4095), (DATA, 4096), (CALLBACK, 4096), (THREAD, 4096),
                          (0x300000, 0x14000), (HEAP, 4096)):
        uc.mem_map(address, size)
    uc.mem_write(CODE, code)
    uc.mem_write(CALLBACK, struct.pack("<I", 0xD65F03C0))

    def write(address, value):
        uc.mem_write(address, struct.pack("<I", value & 0xFFFFFFFF))

    write(BLOC + 0x23, DEVICE)
    write(BLOC + 0x27, MODEL)
    write(DEVICE + 0x8F, DEVICE_ID)
    write(MODEL + 0x27, SCHEDULE_ID if schedule is not None else NULL)
    for pointer, value in ((DEVICE_ID, b"testdevice"), (SCHEDULE_ID, schedule or b"")):
        write(pointer - 1, 94 << 12)
        write(pointer + 7, len(value) * 2)
        uc.mem_write(pointer + 15, value)
    if setup:
        uc.mem_write(DATA + 0x80, struct.pack("<Q", CALLBACK))
    for register, value in (
        (UC_ARM64_REG_LR, CALLBACK + 4), (UC_ARM64_REG_X1, BLOC),
        (UC_ARM64_REG_X2, 20), (UC_ARM64_REG_X15, MANAGED), (UC_ARM64_REG_SP, NATIVE),
        (UC_ARM64_REG_X22, NULL), (UC_ARM64_REG_X26, THREAD), (UC_ARM64_REG_X28, 1),
    ):
        uc.reg_write(register, value)

    calls = []
    def call(engine, *_):
        operation = engine.reg_read(UC_ARM64_REG_X2)
        data = bytes(engine.mem_read(engine.reg_read(UC_ARM64_REG_X0), engine.reg_read(UC_ARM64_REG_X1)))
        calls.append((operation, data))
        engine.reg_write(UC_ARM64_REG_X0, int(accepts))
        engine.reg_write(UC_ARM64_REG_X15, 123)

    uc.hook_add(UC_HOOK_CODE, call, begin=CALLBACK, end=CALLBACK)
    uc.emu_start(CODE, CALLBACK + 4, count=400)
    assert uc.reg_read(UC_ARM64_REG_PC) == CALLBACK + 4
    assert uc.reg_read(UC_ARM64_REG_SP) == NATIVE
    assert uc.reg_read(UC_ARM64_REG_X15) == MANAGED
    assert uc.reg_read(UC_ARM64_REG_X0) == NULL + (0x20 if accepts and setup else 0x30)
    assert calls == expected



def verify_response(code, start, status, response_cid=834, map_cid=86, used=4):
    uc = Uc(UC_ARCH_ARM64, UC_MODE_ARM)
    uc.mem_map(CODE, (len(code)+4095)&~4095)
    uc.mem_map(HEAP, 4096)
    uc.mem_map(CALLBACK, 4096)
    uc.mem_write(CODE, code)

    def write(address, value):
        uc.mem_write(address, struct.pack("<I", value & 0xFFFFFFFF))

    response, mapping, data, key, value = (HEAP + i for i in (0x101, 0x201, 0x301, 0x401, 0x501))
    for pointer, cid in ((response, response_cid), (mapping, map_cid), (data, 90), (key, 94), (value, 94)):
        write(pointer - 1, cid << 12)
    write(response + 7, mapping)
    write(mapping + 15, data)
    write(mapping + 19, used * 2)
    write(data + 11, 8 * 2)
    write(data + 15, 4)
    write(data + 19, NULL)
    write(data + 23, key)
    write(data + 27, value)
    write(key + 7, 6 * 2)
    uc.mem_write(key + 15, b"status")
    write(value + 7, len(status) * 2)
    uc.mem_write(value + 15, status)
    uc.reg_write(UC_ARM64_REG_X0, response)
    uc.reg_write(UC_ARM64_REG_X28, 1)
    uc.reg_write(UC_ARM64_REG_LR, CALLBACK)
    uc.emu_start(start, CALLBACK, count=400)
    assert uc.reg_read(UC_ARM64_REG_PC) == CALLBACK
    return bool(uc.reg_read(UC_ARM64_REG_X0))


def main():
    with open(sys.argv[1], "rb") as binary:
        code = binary.read()
    verify(code, b"schedule1", True, True, [(10, b"testdevice"), (20, b"schedule1")])
    verify(code, None, True, True, [(10, b"testdevice"), (20, b"new")])
    verify(code, b"schedule1", True, False, [(10, b"testdevice")])
    verify(code, b"schedule1", False, False, [])
    if len(sys.argv) == 3:
        entry = int(sys.argv[2], 16)
        assert verify_response(code, entry, b"success")
        assert not verify_response(code, entry, b"failure")
        assert not verify_response(code, entry, b"success", response_cid=835)
        assert not verify_response(code, entry, b"success", map_cid=91)
        assert not verify_response(code, entry, b"success", map_cid=7362)
        assert not verify_response(code, entry, b"success", used=2)
        assert not verify_response(code, entry, b"success", used=100)
    print("Schedule JNI ARM64 identity, stack and response fixtures passed.")


if __name__ == "__main__":
    main()
