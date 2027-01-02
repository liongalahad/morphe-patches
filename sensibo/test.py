import sys,inspect
sys.path[:0]=['Sensibo-Morphe/test','Sensibo-Morphe/power-sync/test']
from verify_gap import *
import verify_checkbox as cb
from unicorn.arm64_const import *
src=inspect.getsource(editor_outcome)
src=src.replace('def editor_outcome(binary, high, active, current, proposed, opposite):','def slider(binary, high, active, current, proposed, opposite, unit="Celsius",rh=False,arrow=0):').replace('binary, "Celsius", False, False, opposite','binary, unit, rh, False, opposite')
src=src[:src.index('    if proposed is None:')]+'''
    state,widget,ctx,box,closure,detail= [HEAP+v for v in (0xe01,0xe31,0xe61,0xe91,0xec1,0xf01)]
    object_int(uc,state+11,widget)
    object_int(uc,widget+11,MANAGER)
    object_int(uc,widget+19,side)
    object_int(uc,widget+23,box)
    memory_long(uc,box+7,bits(current))
    object_int(uc,closure+31,ctx)
    object_int(uc,ctx+27,HEAP+0xf41)
    object_int(uc,HEAP+0xf41+31,ctx)
    object_int(uc,ctx+15,state)
    object_int(uc,ctx+19,MAXIMUM)
    object_int(uc,ctx+31,widget)
    object_int(uc,ctx+23,box)
    object_int(uc,ctx+19,side)
    memory_long(uc,FP,closure)
    memory_long(uc,FP-8,TRUE if arrow>0 else FALSE)
    memory_long(uc,THREAD+0x48,STACK+0x100)
    object_int(uc,argument_descriptor+19,2)
    object_int(uc,argument_descriptor+31,HEAP+0xD01)
    object_int(uc,argument_descriptor+35,0)
    uc.reg_write(UC_ARM64_REG_X30,return_address)
    uc.reg_write(UC_ARM64_REG_X15,FP-8)
    if not arrow:
        uc.reg_write(UC_ARM64_REG_X1,state)
        uc.reg_write(UC_ARM64_REG_D0,bits(proposed))
        uc.reg_write(UC_ARM64_REG_X2,side)
        site=0xc117d4
    elif abs(arrow)==1:
        uc.reg_write(UC_ARM64_REG_X15,FP)
        site=0xc10e88 if arrow<0 else 0xc10f9c
    else:
        site=0xc11014
    uc.emu_start(site,0xc10f50,count=1500)
    assert uc.reg_read(UC_ARM64_REG_PC)==0xc10f50,hex(uc.reg_read(UC_ARM64_REG_PC))
'''+src[src.index('    changed,'):].replace('return can_step, changed, other','return changed, other')
exec(src)
new=read_library('unsigned.apk')
old=read_library('old.apk')
stock=read_library('stock.apk')
assert new==open('new.so','rb').read()
print('Regression:',verify_editor_boundary(stock,new))
checks=0
def test(expected,*args,bin=new,**kw):
 global checks
 result=slider(bin,*args,**kw)
 assert result==expected,(result,expected,args,kw)
 checks+=1
for high in (True,False):
 other=24 if high else 25
 for x in (24.24,24.25,24.29,24.5,24.74,24.75,23,25.5):
  val=math.floor(x*2+0.5)*.5
  test((max(val,24.5) if high else min(val,24.5),other),high,True,24.5,x,other)
 for a in (-2,-1,1,2):
  test((24+math.copysign(.5,a),20 if high else 30),high,True,24,None,20 if high else 30,arrow=a)
  test((24.5 if a>0 else 24.,20 if high else 30),high,True,24.2,None,20 if high else 30,arrow=a)
 for unit,rh in [('Fahrenheit',False),('C',True),('unknown',False),('F',True)]:
  for a in (0,-1,1,-2,2):
   inp=(high,True,24,24.43,other,unit,rh,a)
   test(slider(old,*inp),*inp)
 for u in ('C','Celsius','celsius','Celsius ☀', None):
  test((24.5,other),high,True,24.5,24.51,other,u)
 test((25.,24.1) if high else (24.,24.9),high,True,24.5,24.5,24.1 if high else 24.9)
 test((24.5,24. if high else 25.),high,False,24.5,24.5,24.5)
 test((25. if high else 24.,other),high,True,24.5,24.5,other,bin=old)
 test((10.,10. if high else 30.),high,False,24,9.45,30.)
 test((80.,20. if high else 80.),high,False,24,82.4,20.)
print('Slider cases passed:',checks)
for args in [(False,False),(True,True,0),(False,True,0)]:cb.run(new,cb.READ,*args)
for args in [(True,False),(True,True,2),(False,True,1)]: cb.run(new,cb.WRITE,*args)
for ok in (True,False):cb.run_manual_success(new,ok)
print('Power sync tests passed')
