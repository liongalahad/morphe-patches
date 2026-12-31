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


def verify_key_layout():
    from unicorn.arm64_const import (
        UC_ARM64_REG_X2, UC_ARM64_REG_X4, UC_ARM64_REG_X8, UC_ARM64_REG_X9,
        UC_ARM64_REG_X27, UC_ARM64_REG_X28, UC_ARM64_REG_X29,
    )
    machine = Uc(UC_ARCH_ARM64, UC_MODE_ARM)
    for address, size in [(0xcae000, 0x2000), (0xedf000, 0x1000)]:
        machine.mem_map(address, size)
        machine.mem_write(address, code[address:address + size])
    pool = 0x2000000
    machine.mem_map(pool, 0x50000)
    machine.reg_write(UC_ARM64_REG_X27, pool)
    bullet_string = pool + 0x40001
    machine.mem_write(pool + 0x2c380, struct.pack("<Q", bullet_string))
    # Confirm display reads only the fixed mask, even with an inaccessible model.
    machine.reg_write(UC_ARM64_REG_X8, 0)
    machine.emu_start(0xcaeeb4, 0xcaeebc)
    assert machine.reg_read(UC_ARM64_REG_X9) == bullet_string

    # Follow the real mask constructor up to the stock two-byte-string multiply.
    machine.emu_start(0xcaeec8, 0xcaeecc)
    assert machine.reg_read(UC_ARM64_REG_X1) == bullet_string
    assert machine.reg_read(UC_ARM64_REG_X2) == 6 << 1
    assert struct.unpack_from("<I", code, 0xcaeecc)[0] == (0x94000000 | (((0x84b79c-0xcaeecc)//4)&0x3ffffff))

    # Give every child a distinct synthetic identity. The bounded Column must get
    # Text(name), followed by a Row containing the mask and three actions.
    frame = pool + 0x41000
    array, actions = [frame + i * 0x100 + 1 for i in range(1, 3)]
    name, select_button, delete_button, mask_text, reveal_button = [frame + i * 0x100 + 1 for i in range(5, 10)]
    machine.reg_write(UC_ARM64_REG_X29, frame)
    machine.reg_write(UC_ARM64_REG_X28, 0)
    machine.mem_write(frame - 24, struct.pack("<Q", reveal_button))
    machine.reg_write(UC_ARM64_REG_X2, array)
    machine.emu_start(0xcaee2c, 0xcaeea8)
    machine.reg_write(UC_ARM64_REG_X2, actions)
    machine.mem_write(frame - 56, struct.pack("<Q", select_button))
    machine.mem_write(array + 15, struct.pack("<III", delete_button, 0, name))
    machine.mem_write(actions + 15, struct.pack("<I", mask_text))
    machine.emu_start(0xcaf0b0, 0xcaf0c0)
    assert struct.unpack("<IIII", machine.mem_read(actions + 15, 16)) == (mask_text, reveal_button, select_button, delete_button)
    machine.emu_start(0xcaf14c, 0xcaf150)
    assert machine.reg_read(UC_ARM64_REG_X0) == name
    # Inspect the actual eye widget built for the same row. No model is consulted
    # when assigning the Show tooltip or the icon and callback.
    eye, callback, show_label = frame + 0x1001, frame + 0x1101, frame + 0x1201
    machine.mem_write(array + 19, struct.pack("<I", callback))
    machine.mem_write(pool + 0xaf70, struct.pack("<Q", show_label))
    machine.mem_write(frame - 24, struct.pack("<Q", eye))
    machine.reg_write(UC_ARM64_REG_X0, reveal_button)
    machine.emu_start(0xcaef88, 0xcaef8c)
    for field, expected in ((31, eye), (59, callback), (83, show_label)):
        assert struct.unpack("<I", machine.mem_read(reveal_button + field, 4))[0] == expected
    # Tapping an eye and tapping a check on the same model must use different modes.
    closure, context = frame+0xb01, frame+0xc01
    machine.mem_write(frame+16, struct.pack("<Q",closure))
    machine.mem_write(closure+31, struct.pack("<I",context))
    machine.reg_write(UC_ARM64_REG_X22, frame+0xd01)
    model, row_name = frame+0xf01, frame+0x1501
    machine.mem_write(context+15, struct.pack("<I",model))
    machine.mem_write(model+7, struct.pack("<I",row_name))
    for parent, mode in [(frame+0xd01,1), (frame+0xe01,0)]:
        machine.mem_write(context+11, struct.pack("<I",parent))
        machine.emu_start(0xcaf3dc, 0xcaf3e0)
        assert machine.reg_read(UC_ARM64_REG_X2)==mode
        assert machine.reg_read(UC_ARM64_REG_X4)==row_name
    # Only the matching row gets the check, accent and selected tooltip.
    key = frame+0x1701
    machine.mem_map(0xee0000,0x1000)
    invoke = 0xee0100
    machine.mem_write(invoke, struct.pack("<I",0xd65f03c0))
    machine.mem_write(0xee0090,struct.pack("<Q",invoke))
    machine.mem_write(frame-16,struct.pack("<Q",context))
    machine.mem_write(model+11,struct.pack("<I",key))
    machine.mem_write(key-1,struct.pack("<I",94<<12))
    machine.mem_write(key+7,struct.pack("<I",10))
    machine.mem_write(key+15,b"hello")
    machine.mem_write(frame-56,struct.pack("<Q",0x9901))
    for offset,value in [(0x22348,0x1101),(0x30df0,0x2201),(0x392b0,0x3301),(0x3ba78,0x4401)]:
        machine.mem_write(pool+offset,struct.pack("<Q",value))
    machine.reg_write(UC_ARM64_REG_SP, pool+0x4e000)
    machine.reg_write(UC_ARM64_REG_X15, pool+0x4d000)
    def row_match(uc,address,size,selected):
        assert bytes(uc.mem_read(uc.reg_read(UC_ARM64_REG_X0),5))==b"hello"
        assert uc.reg_read(UC_ARM64_REG_X1)==5
        assert uc.reg_read(UC_ARM64_REG_X2)==2
        assert uc.reg_read(UC_ARM64_REG_X4)==row_name
        uc.reg_write(UC_ARM64_REG_X0,selected)
    for selected in [0,1,0]:
        hook=machine.hook_add(UC_HOOK_CODE,row_match,selected,begin=invoke,end=invoke)
        machine.mem_write(frame-32,struct.pack("<Q",0x7701))
        machine.reg_write(UC_ARM64_REG_X2,eye)
        machine.emu_start(0xcaf02c,0xcaf044)
        machine.hook_del(hook)
        assert struct.unpack("<I",machine.mem_read(eye+11,4))[0] == (0x2201 if selected else 0x3301)
        assert struct.unpack("<I",machine.mem_read(eye+35,4))[0] == (0x9901 if selected else 0x4401)
        assert struct.unpack("<Q",machine.mem_read(frame-32,8))[0] == (0x1101 if selected else 0x7701)
        assert machine.reg_read(UC_ARM64_REG_X15)==pool+0x4d000
        assert machine.reg_read(UC_ARM64_REG_SP)==pool+0x4e000
    # The wrapper is a stock Column with vertical direction and stretch alignment.
    for site, expected in ((0xcaf180, 0x97e59186), (0xcaf188, 0xf964bb60),
                           (0xcaf1ac, 0x91408f63), (0xcaf1b0, 0xf9463863)):
        assert struct.unpack_from("<I", code, site)[0] == expected


verify_key_layout()
print("Native key layout uses separate name and masked-action lines with distinct Show, Select and Delete controls.")


def verify_picker_transitions():
    from unicorn.arm64_const import UC_ARM64_REG_X2, UC_ARM64_REG_X27, UC_ARM64_REG_X28, UC_ARM64_REG_X29
    machine = Uc(UC_ARCH_ARM64, UC_MODE_ARM)
    for address, size in ((0x60b000, 0x1000), (0xedf000, 0x2000), (0xa98000,0x2000), (0xb23000,0x1000), (0xb54000,0x1000)):
        machine.mem_map(address, size)
        machine.mem_write(address, code[address:address+size])
    pool = 0x3000000
    machine.mem_map(pool, 0x30000)
    machine.reg_write(UC_ARM64_REG_X27, pool)
    machine.reg_write(UC_ARM64_REG_X28, 0)
    null = pool + 0x101
    machine.reg_write(UC_ARM64_REG_X22, null)
    navigator = pool + 0x301
    stack = pool + 0x23000
    machine.reg_write(UC_ARM64_REG_X15, stack)
    machine.reg_write(UC_ARM64_REG_SP, stack+4096)
    def write32(address,value):
        machine.mem_write(address,struct.pack("<I",value))
    def write64(address,value):
        machine.mem_write(address,struct.pack("<Q",value))
    def entry(base, route_name, lifecycle):
        item=pool+base+1
        route,settings,text,state=[item+128*i for i in range(1,5)]
        write32(item+7,route)
        write32(item+19,state)
        write64(state+7,lifecycle)
        write32(route+19,settings)
        write32(settings+7,text if route_name is not None else null)
        if route_name is not None:
            write32(text-1,94<<12)
            write32(text+7,len(route_name)*2)
            machine.mem_write(text+15,route_name)
        return item
    active=entry(0x1000,b"/api_keys",10)
    popped=entry(0x1400,b"/api_keys",11)
    main=entry(0x1800,b"/settings",10)
    modal=entry(0x1c00,None,10)
    near=entry(0x2000,b"/api_keyz",10)
    write64(pool+0xa7e0,active+3*128)
    invoke=0xee0100
    write64(0xee0090,invoke)
    write32(invoke,0xd65f03c0)
    events=[]
    def notify(uc,address,size,user):
        events.append(uc.reg_read(UC_ARM64_REG_X2))
    machine.hook_add(UC_HOOK_CODE,notify,begin=invoke,end=invoke)
    for previous,current,expected in (
        (main,active,[6]), (active,active,[]), (active,modal,[6]),
        (popped,main,[7]), (null,main,[]), (popped,null,[7]),
    ):
        events.clear()
        write32(navigator+83,previous)
        machine.reg_write(UC_ARM64_REG_X1,navigator)
        machine.reg_write(UC_ARM64_REG_X0,current)
        machine.emu_start(0x60bde0,0x60bde4,count=1000)
        assert events==expected, (events,expected)
        assert struct.unpack("<I",machine.mem_read(navigator+83,4))[0]==current
        assert machine.reg_read(UC_ARM64_REG_X0)==current and machine.reg_read(UC_ARM64_REG_X1)==navigator
        assert machine.reg_read(UC_ARM64_REG_X15)==stack and machine.reg_read(UC_ARM64_REG_SP)==stack+4096

    # The end of a real route transition notifies the native parent after
    # reaching completed, and restores the original route for Flutter.
    events.clear()
    machine.reg_write(UC_ARM64_REG_X29,stack+128)
    write64(stack+120,active)
    machine.emu_start(0xb549b0,0xb549b4,count=500)
    assert events==[9] and machine.reg_read(UC_ARM64_REG_X2)==active

    # API key lifecycle does not depend on the name of any navigator route.
    events.clear()
    machine.emu_start(0xa98ff0,0xa98ff4,count=500)
    assert events==[3] and machine.reg_read(UC_ARM64_REG_X0)==null
    for state_id,expected in ((0x12fb,[]),(0x12fc,[5])):
        events.clear()
        element=pool+0x3001
        state=pool+0x3301
        write32(state-1,state_id<<12)
        write32(state+15,element)
        write32(element+63,state)
        machine.reg_write(UC_ARM64_REG_X1,element)
        machine.reg_write(UC_ARM64_REG_X2,state)
        machine.emu_start(0xb23a20,0xb23a28,count=500)
        assert events==expected
        assert machine.reg_read(UC_ARM64_REG_X2)==state
        assert struct.unpack("<I",machine.mem_read(state+15,4))[0]==null
        assert struct.unpack("<I",machine.mem_read(element+63,4))[0]==null


verify_picker_transitions()
print("Picker init, exact-class disposal, modal covering and route restoration passed.")


def verify_retained_parent_back():
    from unicorn.arm64_const import UC_ARM64_REG_X2, UC_ARM64_REG_X27, UC_ARM64_REG_X28
    vm = Uc(UC_ARCH_ARM64, UC_MODE_ARM)
    for address, size in ((0x608000, 0x1000), (0xedf000, 0x2000)):
        vm.mem_map(address, size)
        vm.mem_write(address, code[address:address+size])
    pool = 0x3000000
    vm.mem_map(pool, 0x20000)
    entry, route, controller = [pool+n+1 for n in (0x5000, 0x5100, 0x5200)]
    zero = pool+0x6001
    stack = pool+0x14000
    callback = 0xee0100
    vm.mem_write(0xee0090, struct.pack('<Q', callback))
    vm.mem_write(callback, struct.pack('<I', 0xd65f03c0))
    vm.reg_write(UC_ARM64_REG_X27, pool)
    vm.reg_write(UC_ARM64_REG_X28, 0)
    vm.reg_write(UC_ARM64_REG_X22, pool+0x201)
    vm.reg_write(UC_ARM64_REG_SP, stack+4096)
    vm.reg_write(UC_ARM64_REG_X15, stack)
    vm.mem_write(entry+7, struct.pack('<I', route))
    vm.mem_write(route+55, struct.pack('<I', controller))
    vm.mem_write(pool+0x23a0, struct.pack('<Q', zero))

    def claim(machine, address, size, unused):
        assert machine.reg_read(UC_ARM64_REG_X2) == 8
        machine.reg_write(UC_ARM64_REG_X0, decision)

    vm.hook_add(UC_HOOK_CODE, claim, begin=callback, end=callback)
    for decision, end in ((0, 0x608a3c), (1, 0x608af4), (2, 0x608a3c)):
        vm.mem_write(controller+43, struct.pack('<I', 12345))
        vm.reg_write(UC_ARM64_REG_X0, entry)
        vm.emu_start(0x608a38, end, count=100)
        assert vm.reg_read(UC_ARM64_REG_X0) == entry
        assert vm.reg_read(UC_ARM64_REG_X15) == stack
        assert vm.reg_read(UC_ARM64_REG_SP) == stack+4096
        duration, = struct.unpack('<I', vm.mem_read(controller+43, 4))
        assert duration == (zero if decision == 2 else 12345)


verify_retained_parent_back()
print("Picker Back keeps the outgoing route intact and retires it without animation only behind its parent.")
