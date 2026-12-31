"""Compare unsigned standalone APKs before and after the Sync title change."""
import hashlib
import sys
import zipfile
from pathlib import Path

baseline, candidate = map(Path, sys.argv[1:])
assert hashlib.sha256(baseline.read_bytes()).hexdigest() == '4af9ccf308bf5f05660fc434ecb2d43586edc1e1b6c448264b45af5624796ede'
elf = 'lib/arm64-v8a/libapp.so'
with zipfile.ZipFile(baseline) as old, zipfile.ZipFile(candidate) as new:
    assert sorted(old.namelist()) == sorted(new.namelist())
    assert [name for name in old.namelist() if old.read(name) != new.read(name)] == [elf]
    before, after = old.read(elf), new.read(elf)
    assert len(before) == len(after)
    def end(data):
        assert data[0xd0:0xd8] == data[0xd8:0xe0]
        return 0x5a0000 + int.from_bytes(data[0xd0:0xd8], 'little')
    start, limit = end(before), end(after)
    assert limit - start == 64 and not any(before[start:limit])
    site = 0x911e54
    assert int.from_bytes(before[site:site+4], 'little') == 0xd2800080
    assert int.from_bytes(after[site:site+4], 'little') == 0x14000000 | ((start-site)//4)
    for lo, hi in [(0,0xd0), (0xe0,site), (site+4,start), (limit,len(before))]:
        assert before[lo:hi] == after[lo:hi]
print('Only the superscript branch, 64-byte caller guard and ELF segment sizes changed.')
