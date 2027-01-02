"""Exercise the stock Flutter UI hooks using the produced ARM64 library."""
import struct
import sys
import zipfile
from unicorn import Uc, UC_ARCH_ARM64, UC_MODE_ARM, UC_HOOK_CODE
from unicorn.arm64_const import *

with zipfile.ZipFile(sys.argv[1]) as apk:
    library = apk.read("lib/arm64-v8a/libapp.so")

def run(site, response, minutes=0, enabled=False, policy=True, callback=True, bad_id=False):
    cpu = Uc(UC_ARCH_ARM64, UC_MODE_ARM)
    cpu.mem_map(0x5a0000, 0x950000)
    cpu.mem_write(0x5a0000, library[0x5a0000:0xee0000])
    heap, stack, hook = 0x100000000, 0x215000, 0x220000
    cpu.mem_map(heap, 0x10000)
    cpu.mem_map(0x200000, 0x30000)
    def word(address, value):
        cpu.mem_write(address, struct.pack("<I", value & 0xffffffff))
    def quad(address, value):
        cpu.mem_write(address, struct.pack("<Q", value))
    def reg(index, value=None):
        register = UC_ARM64_REG_X0 + index
        if value is not None:
            cpu.reg_write(register, value)
        return cpu.reg_read(register)
    nil, state, widget, bloc, device, pod, duration = [heap + 1 + 0x100 * n for n in range(7)]
    word(pod - 1, (95 if bad_id else 94) << 12)
    word(pod + 7, 12)
    cpu.mem_write(pod + 15, b"pod-01")
    word(state + 11, widget)
    word(widget + 11, bloc)
    word(bloc + 31, device)
    word(device + 143, pod)
    word(state + 23, nil + (32 if enabled else 48))
    word(state + 31, duration)
    quad(duration + 7, 60_000_000 * minutes)
    quad(0xee0088, hook if callback else 0)
    word(hook, 0xd65f03c0)
    quad(0x200090, 0xff01)
    fp = 0x218000
    quad(fp - 8, state)
    quad(fp - 16, state)
    reg(1, state if site == 0xcce9f8 else device)
    reg(3, nil + (48 if policy else 32))
    reg(15, stack)
    reg(22, nil)
    reg(26, 0x200000)
    reg(28, 1)
    cpu.reg_write(UC_ARM64_REG_FP, fp)
    cpu.reg_write(UC_ARM64_REG_SP, 0x213000)
    seen = []
    ends = (0xcad258, 0xcad394, 0xcad3c8, 0xa9add4, 0xa9ae30, 0xcce9fc)
    def inspect(cpu, address, size, data):
        if address == hook:
            seen.append((bytes(cpu.mem_read(reg(0), reg(1))), reg(2), reg(3)))
            reg(0, response)
        if address in ends:
            cpu.emu_stop()
    cpu.hook_add(UC_HOOK_CODE, inspect)
    cpu.emu_start(site, 0x220010, count=150)
    assert cpu.reg_read(UC_ARM64_REG_SP) == 0x213000
    assert reg(15) == stack
    return cpu.reg_read(UC_ARM64_REG_PC), reg(0), reg(1), seen

for address, continuation in [(0xa9add0, 0xa9add4), (0xcce9f8, 0xcce9fc)]:
    assert run(address, 2048 | 45) == (continuation, 0x100000021, 0x100000031, [(b"pod-01", 0, 0)])
    assert run(address, 45, bad_id=True)[1] == 0x100000031
    assert run(address, 45, callback=False)[1] == 0x100000031
assert run(0xa9ae0c, 2048 | 35)[2:] == (35, [(b"pod-01", 0, 0)])
assert run(0xcad254, 2048 | 55, minutes=55, enabled=True)[::3] == (0xcad394, [(b"pod-01", 1, 2048 | 55)])
assert run(0xcad254, 55, minutes=55)[::3] == (0xcad394, [(b"pod-01", 1, 55)])
assert run(0xcad254, 8192, minutes=0, enabled=True)[::3] == (0xcad394, [(b"pod-01", 1, 2048)])
assert run(0xcad254, 4096, minutes=55, enabled=True)[::3] == (0xcad3c8, [(b"pod-01", 1, 2048 | 55)])
assert run(0xcad254, 0, minutes=55, enabled=True, policy=False)[::3] == (0xcad258, [])
assert run(0xcad254, 0, minutes=55, enabled=True, callback=False)[::3] == (0xcad3c8, [])
assert run(0xcad254, 0, minutes=1440, enabled=True)[::3] == (0xcad3c8, [])

def word(address):
    return struct.unpack_from("<I", library, address)[0]

def destination(address):
    offset = word(address) & 0x3ffffff
    return address + ((offset ^ (1 << 25)) - (1 << 25)) * 4

assert word(0xccea88) == 0x9100c2de
assert word(0xcaddc8) == 0x9100c2c0
assert word(0x920a8c) == 0xa9bf79fd      # Stock route.
assert word(0xcad0a4) == 0x97eee219 or destination(0xcad0a4) == 0x666908
assert destination(0xcad064) == 0xcad100  # Stock update and policy check.
assert destination(0xcad3c0) == 0xcadb84
assert destination(0xcad3e8) == 0xcad5dc
assert struct.unpack_from("<Q", library, 0x110)[0] >= 0x90
print("Native Auto Off route, picker, switch, badges, policy and local save fixtures passed.")
