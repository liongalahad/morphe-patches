"""Compare the two single-patch outputs to the combined result and the official ARM64 split."""
import sys,zipfile,hashlib,struct
from pathlib import Path
paths=sys.argv[1:]
assert len(paths)==4
def lib(p):
 with zipfile.ZipFile(p) as z:return z.read("lib/arm64-v8a/libapp.so")
stock,half,auto,both=map(lib,paths)
assert hashlib.sha256(stock).hexdigest()=='179792a7ac91265ab631103c631f29fb5e34967ca48645557c9a092673872358'
assert hashlib.sha256(half).hexdigest()=='0402359030832ebb3b6d78995bc198420b198ce71c9205dc48d525342e92c93b'
assert len(stock)==len(half)==len(auto)==len(both)
expected=bytearray(auto)
for p in (0xc0f368,0xc0f37c,0xc0f588,0xc0f614,0xc0f63c,0xc10f38,0xed61d0,0xed7200):
 n={0xed61d0:724,0xed7200:328}.get(p,4)
 assert stock[p:p+n]==auto[p:p+n] and stock[p:p+n]!=half[p:p+n]
 expected[p:p+n]=half[p:p+n]
assert expected==both
for i,path in enumerate(paths[1:]):
 with zipfile.ZipFile(path) as z:
  bridge='lib/arm64-v8a/libmorphe_sensibo_sync.so'
  icon='assets/flutter_assets/lib/assets/images/morphe_settings.svg'
  assert (bridge in z.namelist())==(i>0)
  assert (icon in z.namelist())==(i>0)
  if i>0:
   assert b'#21C1A2' in z.read(icon) and z.getinfo(bridge).compress_type==0
   assert b'app/sensibo/morphe/key/Geo;' in b''.join(z.read(f) for f in z.namelist() if f.endswith('.dex'))
  else:assert z.namelist().count('classes.dex')==1 and 'classes2.dex' not in z.namelist()
print('Passed independent selection, both-patch equivalence, ARM64 input and extension isolation.')
