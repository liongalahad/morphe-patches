"""Run the ELF from the produced APK in AArch64 emulation, stopping at JNI."""
import struct,sys,zipfile
from unicorn import Uc,UC_ARCH_ARM64,UC_MODE_ARM,UC_HOOK_CODE
from unicorn.arm64_const import *
lib=zipfile.ZipFile(sys.argv[1]).read('lib/arm64-v8a/libapp.so')
def fixture(subscribed,entry,on):
    u=Uc(UC_ARCH_ARM64,UC_MODE_ARM)
    u.mem_map(0x5a0000,0x960000);u.mem_write(0x5a0000,lib[0x5a0000:0xee0000])
    heap=0x100000000;nil=heap+1
    u.mem_map(heap,0x20000);u.mem_map(0x200000,0x30000)
    def w(p,v):u.mem_write(p,struct.pack('<I',v&0xffffffff))
    def q(p,v):u.mem_write(p,struct.pack('<Q',v))
    def r(p):return struct.unpack('<Q',u.mem_read(p,8))[0]
    def b(v):return nil+(32 if v else 48)
    def setreg(i,v):u.reg_write(UC_ARM64_REG_X0+i,v)
    def reg(i):return u.reg_read(UC_ARM64_REG_X0+i)
    ctx,widget,bloc,device,child,closure,event,fence,action=[nil+256*i for i in range(1,10)]
    fp=0x218000;sp=0x217000;cb=0x220000
    w(ctx+15,widget);w(widget+19,bloc);w(bloc+35,device);w(ctx+19,b(entry))
    w(child+11,ctx);w(closure+31,child);q(fp+16,closure);q(fp-24,ctx);q(fp-8,ctx)
    w(event+7,fence);w(event+11,action);q(fp-16,event)
    q(0xee0080,cb);w(cb,0xd65f03c0);w(0x62f860,0xd65f03c0)
    setreg(15,sp);setreg(22,nil);setreg(28,1);u.reg_write(UC_ARM64_REG_FP,fp);u.reg_write(UC_ARM64_REG_SP,0x211000)
    calls=[]
    def hook(uc,pc,size,data):
        if pc==cb:
            assert reg(2)==100
            calls.append(tuple(r(reg(0)+8*i) for i in range(3)))
            setreg(0,1 if on else 2)
        if pc==0x62f860:setreg(0,b(on))
    u.hook_add(UC_HOOK_CODE,hook)
    def run(a,z):
        u.emu_start(a,z,count=200)
        assert u.reg_read(UC_ARM64_REG_PC)==z,(hex(a),hex(u.reg_read(UC_ARM64_REG_PC)))
        assert reg(15)==sp and u.reg_read(UC_ARM64_REG_SP)==0x211000,(hex(reg(15)),hex(u.reg_read(UC_ARM64_REG_SP)),hex(u.reg_read(UC_ARM64_REG_PC)),calls)
    setreg(0,b(subscribed));run(0xcec21c,0xcec31c)
    setreg(4,ctx);setreg(6,b(not on));run(0xcec398,0xcec39c)
    assert reg(6)==b(not on if subscribed else on)
    assert calls==([] if subscribed else [(30,device,b(entry))]);calls.clear()
    setreg(0,ctx);setreg(1,b(on));setreg(2,child);run(0xced270,0xced274)
    assert calls==([] if subscribed else [(31 if on else 32,device,b(entry))]);calls.clear()
    run(0xced4ac,0xced418 if subscribed else 0xced4b0)
    run(0xced2a0,0xced2a4 if subscribed else 0xced2e0)
    run(0xcec4a0,0xcec4a4);assert reg(16)==b(False)
    run(0xa8b004,0xa8b008);assert r(fp-16)==event
    w(widget-1,834<<12);setreg(0,widget);run(0xa8b00c,0xa8b010)
    assert calls==([(33,fence,action)] if on else [])
    calls.clear();w(widget-1,835<<12);setreg(0,widget);run(0xa8b00c,0xa8b010);assert not calls
    setreg(0,nil);run(0xa8b00c,0xa8b010);assert not calls
for s in [False,True]:
 for d in [False,True]:
  for v in [False,True]:fixture(s,d,v)
print("Geofence ARM64 checks passed: both directions, read/write, cloud separation, badge, success/failure and stack.")
