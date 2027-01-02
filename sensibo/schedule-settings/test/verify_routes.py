"""Execute the actual unsigned APK's Dart ARM64 branches with a fixture callback."""
import sys,struct,zipfile
from unicorn import Uc,UC_ARCH_ARM64,UC_MODE_ARM,UC_HOOK_CODE
from unicorn.arm64_const import *
with zipfile.ZipFile(sys.argv[1]) as z:
    code=z.read('lib/arm64-v8a/libapp.so')
heap=0x100000000
nil=heap+1
bloc,widget,closure,row,ctx,pod,ident,ui=[heap+i for i in range(0x101,0x901,0x100)]
managed=0x311000
native=0x300000
pp=0x400000
callback=0x500000
thread=0x600000
def run(site,target,op,result,local=True,enabled=True,react=True):
    u=Uc(UC_ARCH_ARM64,UC_MODE_ARM)
    u.mem_map(0x5a0000,0x960000)
    u.mem_write(0x5a0000,code[0x5a0000:0xee0000])
    for address,size in ((heap,0x10000),(native,0x13000),(pp,0x40000),(callback,4096)):
        u.mem_map(address,size)
    def w(addr,val):u.mem_write(addr,struct.pack('<I',val&0xffffffff))
    def q(addr,val):u.mem_write(addr,struct.pack('<Q',val))
    q(0xee0080,callback);w(callback,0xd65f03c0)
    w(closure+31,widget);w(ctx+15,widget);w(ctx+19,row)
    w(bloc+35,pod);w(bloc+39,ui);w(ui+39,ident);w(row+7,ident)
    w(ident-1,94<<12);w(ident+7,54 if local else 8);u.mem_write(ident+15,b'mr_'+b'0'*24)
    w(widget+19,bloc);w(row+43,nil+48)
    q(managed+0x80-8,ctx)
    regs={UC_ARM64_REG_X0:bloc,UC_ARM64_REG_X1:bloc,UC_ARM64_REG_X2:closure,
          UC_ARM64_REG_X3:nil+32,UC_ARM64_REG_X15:managed,UC_ARM64_REG_X22:nil,
          UC_ARM64_REG_X26:thread,UC_ARM64_REG_X27:pp,UC_ARM64_REG_X28:1,
          UC_ARM64_REG_FP:managed+0x80,UC_ARM64_REG_SP:native}
    if site==0xcca870:
        regs.update({UC_ARM64_REG_X1:row,UC_ARM64_REG_X2:ui,UC_ARM64_REG_LR:site+4})
        w(row+11,ident);w(row+35,nil+32)
    if site==0xd02c74:
        regs.update({UC_ARM64_REG_X1:row,UC_ARM64_REG_X3:nil+(32 if enabled else 48),UC_ARM64_REG_LR:site+4})
    if site==0xd029fc:
        regs[UC_ARM64_REG_X2]=ident
        regs[UC_ARM64_REG_X3]=nil+(32 if enabled else 48)
        w(row+43,nil+(48 if enabled else 32))
    if site==0xcca20c:
        q(managed+0x80-8,widget)
        regs.update({UC_ARM64_REG_X0:nil+(32 if enabled else 48),UC_ARM64_REG_LR:site+4})
    token=123456789
    if site in (0xcca7fc,0xccb3b8,0xccb214,0xccb4b4):
        regs[UC_ARM64_REG_LR]=site+4
        q(managed+0x80+24,closure)
        w(closure+31,ctx);w(ctx+7,3);w(ctx+15,bloc);w(ctx+23,token<<1)
    if site==0xcca7fc:
        regs.update({UC_ARM64_REG_X0:widget,UC_ARM64_REG_X2:ctx})
        w(ctx+23,0)
    if site==0xccb3b8:
        q(managed+0x80,managed+0x100);q(managed+0x100+24,closure)
        q(managed+0x88,0xccb364 if local else 0)
        regs.update({UC_ARM64_REG_X3:ui,UC_ARM64_REG_X1:widget})
    if site==0xccb214:regs[UC_ARM64_REG_X1]=ctx
    if site==0xccb4b4:
        w(ctx+15,bloc);w(pod+35,row)
        regs.update({UC_ARM64_REG_X0:pod,UC_ARM64_REG_X1:widget,UC_ARM64_REG_X2:ctx,UC_ARM64_REG_LR:site+4})
    if site in (0xd0095c,0xd022a0):
        # The original visual and spoken checks use different registers.
        regs[UC_ARM64_REG_LR]=site+4
        w(ui+43,pod)
        flag=nil+(32 if react else 48)
        if site==0xd0095c:regs.update({UC_ARM64_REG_X1:ui,UC_ARM64_REG_X2:flag})
        else:regs.update({UC_ARM64_REG_X0:ui,UC_ARM64_REG_X1:flag})
    for r,v in regs.items():u.reg_write(r,v)
    calls=[]
    def cb(uc,*_):
        assert uc.reg_read(UC_ARM64_REG_X2)==100
        args=struct.unpack('<7Q',uc.mem_read(uc.reg_read(UC_ARM64_REG_X0),56))
        assert args[4:]==(thread,nil,pp)
        if op in (6,15,17):assert args[3]==token
        calls.append(args[:3])
        for reg in range(UC_ARM64_REG_X0,UC_ARM64_REG_X17+1):uc.reg_write(reg,0xff)
        uc.reg_write(UC_ARM64_REG_X0,result)
    u.hook_add(UC_HOOK_CODE,cb,begin=callback,end=callback)
    u.emu_start(site,target,count=300)
    assert u.reg_read(UC_ARM64_REG_PC)==target,(hex(site),hex(u.reg_read(UC_ARM64_REG_PC)))
    assert u.reg_read(UC_ARM64_REG_SP)==native and u.reg_read(UC_ARM64_REG_X15)==managed
    assert u.reg_read(UC_ARM64_REG_LR)==site+4
    assert [args[0] for args in calls]==([op] if op else [])
    if site==0xcca870:
        if local: assert calls[0][1]==bloc
        expected=nil+(32 if result==1 or not local else 48)
        assert struct.unpack('<I',u.mem_read(row+11,4))[0]==((nil if local else ident)&0xffffffff)
        # Run the stock serializer's isEnabled load and map-value store.
        u.reg_write(UC_ARM64_REG_X0,widget)
        u.emu_start(0xb36698,0xb366a4,count=4)
        assert struct.unpack('<I',u.mem_read(widget+43,4))[0]==expected&0xffffffff
    if site==0xcca7fc:
        assert calls==[(16,bloc,nil)]
        assert struct.unpack('<II',u.mem_read(ctx+19,8))==(widget&0xffffffff,token<<1)
    if site==0xccb3b8:
        assert struct.unpack('<II',u.mem_read(ui+19,8))==(widget&0xffffffff,token<<1 if local else 0)
    if site==0xccb214:
        assert calls==[(17,bloc,nil)]
        assert u.reg_read(UC_ARM64_REG_X0)==row&0xffffffff
    if op==8:
        assert calls==[(8,row,nil+(32 if enabled else 48))]
        assert struct.unpack('<I',u.mem_read(row+43,4))[0]==(33 if enabled else 49)
    if op==13:assert calls==[(13,ui,nil)]
    if op==14:assert calls==[(14,bloc,nil)]
    if op==15:
        assert calls==[(15,bloc,pod)]
        assert u.reg_read(UC_ARM64_REG_X1)==widget and u.reg_read(UC_ARM64_REG_X2)==ctx
        assert u.reg_read(UC_ARM64_REG_X3)==row&0xffffffff
    if target==0xd02a44:
        assert u.reg_read(UC_ARM64_REG_X1)==bloc and u.reg_read(UC_ARM64_REG_X2)==ident
    if target==0xccb24c:assert u.reg_read(UC_ARM64_REG_X1)==widget
    if target==0xd02d2c:
        assert u.reg_read(UC_ARM64_REG_X1)==widget and u.reg_read(UC_ARM64_REG_X2)==row
        assert calls==[(4,row,nil+(32 if enabled else 48))]
        expected=enabled if result==1 else not enabled
        assert struct.unpack('<I',u.mem_read(row+43,4))[0]==(33 if expected else 49)
    if target in (0xcca7bc,0xcee8e4):
        assert u.reg_read(UC_ARM64_REG_X1)==bloc and u.reg_read(UC_ARM64_REG_X2)==closure
run(0xcca7fc,0xcca800,16,123456789)
run(0xccb3b8,0xccb3bc,0,0)
run(0xccb3b8,0xccb3bc,0,0,local=False)
run(0xccb214,0xccb218,17,0)
run(0xccb4b4,0xccb4b8,15,1)
run(0xcca20c,0xcca2ec,14,1,enabled=False)
run(0xcca20c,0xcca210,14,3,enabled=True)
run(0xcca20c,0xcca2ec,14,0,enabled=True)
run(0xcca20c,0xcca210,14,0,enabled=False)
run(0xd029fc,0xd02a44,4,0) # cloud ID collides with the phone prefix
for state in (1,2,0):run(0xcca870,0xcca880,10,state)
run(0xcca870,0xcca904,None,0,False)
for decision,destination in [(0,0xcca7bc),(1,0xccb24c),(2,0xccb24c),(3,0xcee8e4),(4,0xcca7bc)]:
    run(0xcca75c,destination,2,decision)
run(0xcee8b4,0xccb24c,3,1)
run(0xcee8b4,0xcee8e4,3,0,False)
for enabled in [False,True]:
    run(0xd02c74,0xd02c78,8,1,local=False,enabled=enabled)
    run(0xd029fc,0xd02d2c,4,1,enabled=enabled)
    run(0xd029fc,0xd02d2c,4,2,enabled=enabled)
for site,phone,cloud,no_cr in [(0xd0095c,0xd00a70,0xd00960,0xd00a70),
                                (0xd022a0,0xd02380,0xd022a4,0xd02388)]:
    run(site,phone,13,1)
    run(site,cloud,13,0) # same prefix, no owned row
    run(site,cloud,13,2) # failed ownership check
    run(site,cloud,13,0,local=False)
    run(site,phone,13,1,local=False) # exact phone-owned component on a cloud AC row
    run(site,no_cr,None,0,local=False,react=False)
print("Phone switch, spoken label, ownership, both toggle states and rollback passed.")
run(0xd029fc,0xd02a44,26,0,local=False) # an AC-only schedule falls through after the ownership check
run(0xd029fc,0xd02a44,None,0,local=False,enabled=False) # disabling skips the key check
print('APK ARM64 save, failure, delete, conversion, toggle, callback, return address and stack checks passed.')

# Exercise the original Flutter enum callback, menu construction and the
# distinct label/semantics lookup with an unchanged stock 'false' field.
def menu_case(pool,action):
    u=Uc(UC_ARCH_ARM64,UC_MODE_ARM)
    u.mem_map(0x5a0000,0x960000)
    u.mem_write(0x5a0000,code[0x5a0000:0xee0000])
    for address,size in ((heap,0x10000),(native,0x13000),(pp,0x40000),(callback,4096)):
        u.mem_map(address,size)
    def w(addr,val):u.mem_write(addr,struct.pack('<I',val&0xffffffff))
    def q(addr,val):u.mem_write(addr,struct.pack('<Q',val))
    q(0xee0080,callback);w(callback,0xd65f03c0)
    values={off:heap+0x2001+16*n for n,off in enumerate([3480,3488,3496])}
    for off,val in values.items():q(pp+0x38000+off,val)
    deviceId=heap+0x1301
    w(deviceId-1,94<<12);w(deviceId+7,8);u.mem_write(deviceId+15,b'pod1')
    w(pod+143,deviceId);w(bloc+35,pod);w(bloc+39,ui);w(ui+39,nil)
    w(ui+11,nil+48);w(widget+19,bloc)
    w(closure+31,ctx);w(ctx+11,row);w(row+15,widget);w(ctx+15,values[pool])
    q(managed,closure)
    q(thread+72,0);q(thread+144,nil+0xa00);q(thread+120,pp)
    regs={UC_ARM64_REG_X15:managed,UC_ARM64_REG_X22:nil,UC_ARM64_REG_X26:thread,
          UC_ARM64_REG_X27:pp,UC_ARM64_REG_X28:1,UC_ARM64_REG_SP:native,
          UC_ARM64_REG_LR:callback+4,UC_ARM64_REG_FP:managed+0x80}
    for r,v in regs.items():u.reg_write(r,v)
    calls=[]
    def cb(uc,*_):
        op=uc.reg_read(UC_ARM64_REG_X2)
        calls.append(op)
        uc.reg_write(UC_ARM64_REG_X0,int(op in (10,action) or (op==17 and action==16) or (op==18 and action==15)))
    u.hook_add(UC_HOOK_CODE,cb,begin=callback,end=callback)
    u.emu_start(0xcf1db8,callback+4,count=500)
    assert calls==[10,action],calls
    fp=managed+0x80
    q(fp-8,widget);q(fp-24,ctx)
    u.emu_start(0xcf1a88,0xcf1ac4,count=500)
    assert struct.unpack('<Q',u.mem_read(fp-16,8))[0]==values[pool]
    u.reg_write(UC_ARM64_REG_X2,ui)
    u.emu_start(0xcf1c58,0xcf1c64,count=80)
    expected={3480:nil,3488:nil+32,3496:nil+48}[pool]
    assert u.reg_read(UC_ARM64_REG_X1)==expected
    assert struct.unpack('<I',u.mem_read(ui+11,4))[0]==33+16
    if expected==nil:
        u.emu_start(0xcf1c64,0xcf1c88,count=10)
    else:
        u.emu_start(0xcf1c64,0xcf1c7c,count=10)
        assert u.reg_read(UC_ARM64_REG_X2)==expected
for pair in [(3488,16),(3496,15),(3480,22)]:menu_case(*pair)
print('Original On, Off and No change callbacks, selected enum and localized label inputs passed.')

# Execute the stock context allocator and the nested save callback -> GET
# call frame. This exercises the real saved LR, FP, compressed pointers and
# Context counts instead of pre-populating the extra slot by hand.
def callback_chain(success, get_error=False):
    u=Uc(UC_ARCH_ARM64,UC_MODE_ARM)
    u.mem_map(0x5a0000,0x960000)
    u.mem_write(0x5a0000,code[0x5a0000:0xee0000])
    for address,size in ((heap,0x10000),(native,0x13000),(pp,0x40000),(callback,4096)):
        u.mem_map(address,size)
    def w(addr,val):u.mem_write(addr,struct.pack('<I',val&0xffffffff))
    def q(addr,val):u.mem_write(addr,struct.pack('<Q',val))
    def read(addr):return struct.unpack('<I',u.mem_read(addr,4))[0]
    q(0xee0080,callback);w(callback,0xd65f03c0)
    q(thread+72,0);q(thread+144,0);q(thread+96,heap+0x3000);q(thread+104,heap+0x9000)
    w(bloc+31,widget);w(bloc+35,pod);w(bloc+39,ui)
    response,mapping,data,key,value=[heap+i for i in range(0x1001,0x1501,0x100)]
    for ptr,cid in ((response,834),(mapping,86),(data,90),(key,94),(value,94)):
        w(ptr-1,cid<<12)
    w(response+7,mapping);w(mapping+15,data);w(mapping+19,4)
    w(data+11,4);w(data+15,key);w(data+19,value)
    w(key+7,12);u.mem_write(key+15,b'status')
    w(value+7,14);u.mem_write(value+15,b'success' if success else b'failure')
    regs={UC_ARM64_REG_X1:bloc,UC_ARM64_REG_X2:widget,UC_ARM64_REG_X15:managed,
          UC_ARM64_REG_X22:nil,UC_ARM64_REG_X26:thread,UC_ARM64_REG_X27:pp,
          UC_ARM64_REG_X28:1,UC_ARM64_REG_SP:native}
    for r,v in regs.items():u.reg_write(r,v)
    token=987654321
    calls=[]
    def cb(uc,*_):
        op,owner,arg,identity=struct.unpack('<4Q',uc.mem_read(uc.reg_read(UC_ARM64_REG_X0),32))
        assert owner==bloc
        assert identity==(0 if op==16 else token)
        calls.append(op)
        uc.reg_write(UC_ARM64_REG_X0,token if op==16 else 0)
    u.hook_add(UC_HOOK_CODE,cb,begin=callback,end=callback)
    def execute(start,stop):
        u.reg_write(UC_ARM64_REG_X15,managed)
        u.emu_start(start,stop,count=800)
        assert u.reg_read(UC_ARM64_REG_PC)==stop
    execute(0xcca7bc,0xcca800)
    save=u.reg_read(UC_ARM64_REG_X2)
    assert read(save+7)==3 and read(save+23)==token*2
    w(closure+31,save);q(managed,response);q(managed+8,closure)
    execute(0xccb32c,0xccb3bc)
    refresh=u.reg_read(UC_ARM64_REG_X3)
    assert refresh==save+32 and read(refresh+7)==3 and read(refresh+23)==token*2
    w(closure+31,refresh);q(managed,pod);q(managed+8,closure)
    if get_error:execute(0xccb1f0,0xccb218)
    else:execute(0xccb464,0xccb4b8)
    assert calls==[16,6 if success else 17,17 if get_error else 15]
for success,get_error in ((True,False),(True,True),(False,False)):
    callback_chain(success,get_error)
print("Original ARM64 allocator and complete save/refresh token chain passed.")

def confirmation(accept,back=None):
    u=Uc(UC_ARCH_ARM64,UC_MODE_ARM)
    u.mem_map(0x5a0000,0x960000)
    u.mem_write(0x5a0000,code[0x5a0000:0xee0000])
    for address,size in ((heap,0x10000),(native,0x13000),(pp,0x40000),(callback,4096)):
        u.mem_map(address,size)
    def w(addr,val):u.mem_write(addr,struct.pack('<I',val&0xffffffff))
    def q(addr,val):u.mem_write(addr,struct.pack('<Q',val))
    def read(addr):return struct.unpack('<I',u.mem_read(addr,4))[0]
    q(0xee0080,callback)
    for stub in (callback,0xa17b20,0xed4498,0x97efe0):w(stub,0xd65f03c0)
    q(thread+72,0);q(thread+144,0);q(thread+96,heap+0x3000);q(thread+104,heap+0x9000)
    w(widget+15,row);w(widget+19,bloc);w(bloc+35,pod);w(bloc+39,ui)
    w(pod+143,ident);w(ui+39,ident);w(ui+7,nil+32)
    w(ident-1,94<<12);w(ident+7,8);u.mem_write(ident+15,b'pod1')
    labels=heap+0x9001
    marker=123456
    w(labels+15,marker);w(labels+19,ident);w(labels+23,pod);w(labels+27,row)
    for r,v in {UC_ARM64_REG_X1:widget,UC_ARM64_REG_X15:managed,UC_ARM64_REG_X22:nil,
            UC_ARM64_REG_X26:thread,UC_ARM64_REG_X27:pp,UC_ARM64_REG_X28:1,
            UC_ARM64_REG_SP:native}.items():u.reg_write(r,v)
    calls=[]
    def cb(uc,*_):
        op=uc.reg_read(UC_ARM64_REG_X2)
        if op==100:
            op,owner,arg=struct.unpack('<3Q',uc.mem_read(uc.reg_read(UC_ARM64_REG_X0),24))
            assert owner==bloc
            if op==2:assert arg==marker
        calls.append(op)
        response={10:1,25:0,19:4,20:labels,2:4,14:3}[op]
        if op==20 and back=="ordinary" and calls.count(20)==2:response=0
        uc.reg_write(UC_ARM64_REG_X0,response)
    u.hook_add(UC_HOOK_CODE,cb,begin=callback,end=callback)
    def execute(start,stop):
        u.emu_start(start,stop,count=1200)
        assert u.reg_read(UC_ARM64_REG_PC)==stop,(calls,hex(u.reg_read(UC_ARM64_REG_PC)))
    execute(0xcca6f0,0xcca21c)
    dialog=u.reg_read(UC_ARM64_REG_X2)
    assert read(dialog+7)==3 and read(dialog+19)==row&0xffffffff
    execute(0xcca2b0,0xcca2e4)
    assert calls==[10,25,19,20] and read(dialog+23)==marker
    sp=u.reg_read(UC_ARM64_REG_X15)
    assert struct.unpack('<QQ',u.mem_read(sp+32,16))==(ident,pod)
    assert struct.unpack('<Q',u.mem_read(sp+24,8))[0]==row
    w(closure+31,dialog)
    u.reg_write(UC_ARM64_REG_X15,managed)
    q(managed+8,closure)
    if accept:
        execute(0xcca688,0xcca7bc)
        assert calls==[10,25,19,20,10,25,19,2]
    else:
        execute(0xcca118,0xcca174)
        assert calls==[10,25,19,20]
    assert read(dialog+23)==0
    if back is None:return
    # After Save -> Cancel, a real Back receives the original BuildContext.
    # Enter the stock dirty check and verify it chooses the unsaved path.
    assert not accept
    u.reg_write(UC_ARM64_REG_X15,managed)
    u.reg_write(UC_ARM64_REG_X1,widget)
    u.reg_write(UC_ARM64_REG_X2,row)
    execute(0xcca18c,0xcca1cc)
    second=u.reg_read(UC_ARM64_REG_X2)
    assert second!=dialog and read(second+23)==0
    execute(0xcca20c,0xcca210)
    fp=u.reg_read(UC_ARM64_REG_FP)
    q(fp-40,ctx) # localized Discard supplied by the stock lookup
    q(fp-32,widget)
    q(fp-16,bloc)
    execute(0xcca2b0,0xcca2e4)
    sp=u.reg_read(UC_ARM64_REG_X15)
    assert struct.unpack('<Q',u.mem_read(sp+24,8))[0]==ctx
    expected=(bloc,widget) if back=="ordinary" else (ident,pod)
    assert struct.unpack('<QQ',u.mem_read(sp+32,16))==expected
    assert read(second+23)==(0 if back=="ordinary" else marker|(1<<29))
    w(closure+31,second)
    u.reg_write(UC_ARM64_REG_X15,managed)
    q(managed+8,closure)
    if back=="enable":
        execute(0xcca688,0xcca7bc)
        assert calls==[10,25,19,20,14,20,10,25,19,2]
    else:
        # The first pop dismisses the dialog, the second closes the editor.
        execute(0xcca118,0xcca170)
        assert calls==[10,25,19,20,14,20]
        assert u.reg_read(UC_ARM64_REG_X1)==row
    assert read(second+23)==0
for accept in (False,True):confirmation(accept)
for back in ("discard","enable","ordinary"):confirmation(False,back)
print("Save -> Cancel -> Back preserves Discard and checks single-use enable consent.")
print("Flutter confirmation labels, cancel and single-use positive callback passed.")

# Run the actual growable-list construction, including both return-address guards.
# A direct superscript caller and a different plusText caller must be unchanged.
def check_sync_title(inner,outer,length):
    u=Uc(UC_ARCH_ARM64,UC_MODE_ARM)
    u.mem_map(0x5a0000,0x960000)
    u.mem_write(0x5a0000,code[0x5a0000:0xee0000])
    u.mem_map(heap,0x10000)
    u.mem_map(managed,0x1000)
    fp=managed+0x100
    parent=managed+0x200
    array,spans,title,badge=bloc,widget,closure,row
    u.mem_write(fp,struct.pack('<QQ',parent,inner))
    u.mem_write(parent+8,struct.pack('<Q',outer))
    u.mem_write(fp-24,struct.pack('<Q',array))
    u.mem_write(array+15,struct.pack('<II',title-heap,badge-heap))
    u.reg_write(UC_ARM64_REG_FP,fp)
    u.reg_write(UC_ARM64_REG_X0,spans)
    u.reg_write(UC_ARM64_REG_X22,nil)
    u.emu_start(0x911e44,0x911e5c,count=40)
    assert u.reg_read(UC_ARM64_REG_PC)==0x911e5c
    assert struct.unpack('<II',u.mem_read(spans+11,8))==(length*2,array-heap)
    assert struct.unpack('<II',u.mem_read(array+15,8))==(title-heap,(nil if length==1 else badge)-heap)
for site,callee in [(0xcc742c,0x911a28),(0x911b98,0x911bb0)]:
    assert struct.unpack_from('<I',code,site)[0]==0x94000000|(((callee-site)//4)&0x3ffffff)
check_sync_title(0x911b9c,0xcc7430,1)
check_sync_title(0x911b9c,0xcc7434,2)
check_sync_title(0x911b98,0xcc7430,2)
print('Sync title retains styled first span. Other superscript callers retain both spans.')
