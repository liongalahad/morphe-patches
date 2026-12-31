"""Check that the real ARM64 build changed only guarded Schedule instructions."""
import hashlib
import sys
import zipfile

ELF = "lib/arm64-v8a/libapp.so"
NATIVE_CODE = 0xED9000
SITES = {
    0x911e54,
    0xcca1ac, 0xcca1c8, 0xcca2b0, 0xcca158,
    0xcca7e0, 0xcca7fc, 0xccb39c, 0xccb3b8, 0xccb214,
    0xcca20c, 0xccb4b4,
    0xd0095c, 0xd022a0,
    0xcf1c58,
    0xcca3b8, 0xcfef90, 0xcff720, 0x9a58e4, 0xd026ac, 0x9a592c, 0xd00234, 0xcca75c, 0xcee8b4, 0xcca870, 0xceeac8, 0xd029fc, 0xd02c74, 0xa3f4d0,
    0xAAEDC8, 0xCEFA28, 0xCF0288, 0xCF0C00, 0xCF0C98,
    0xCF0E64, 0xCF0EE0, 0xCF0F68, 0xCF1030, 0xCF1138,
    0xCF121C, 0xCF1A88, 0xCF1E4C, 0xCCA710, 0xCCB34C,
}


def verify(original, patched):
    with zipfile.ZipFile(original) as before, zipfile.ZipFile(patched) as after:
        assert after.testzip() is None
        base = before.read(ELF)
        result = after.read(ELF)
        assert len(base) == len(result)
        # The entire geofence save/response path must remain stock.
        assert base[0xcc69d0:0xcc6f8c] == result[0xcc69d0:0xcc6f8c]
        assert hashlib.sha256(base).hexdigest() == (
            "9743cd3a90ac2061b4622cecf62fb45bb3df2d6c8fb592f17f807194bfbfc88e"
        )
        rx_end = 0x5A0000 + int.from_bytes(result[0xD0:0xD8], "little")
        assert NATIVE_CODE < rx_end < 0xEE0000
        assert result[0xD0:0xD8] == result[0xD8:0xE0]
        assert not any(base[NATIVE_CODE:rx_end])
        permitted = set(range(0xD0, 0xE0)) | set(range(NATIVE_CODE, rx_end))
        for site in SITES:
            assert base[site:site + 4] != result[site:site + 4], hex(site)
            permitted.update(range(site, site + 4))
        for offset, (old, new) in enumerate(zip(base, result)):
            if old != new:
                assert offset in permitted, hex(offset)

        for path in (

            "lib/arm64-v8a/libflutter.so",
            "assets/flutter_assets/lib/assets/images/morphe_settings.svg",
        ):
            assert before.read(path) == after.read(path), path
        bridge = "lib/arm64-v8a/libmorphe_sensibo_sync.so"
        assert before.read(bridge) != after.read(bridge)
        assert b"Java_app_sensibo_morphe_key_PowerBridge_installNative" in after.read(bridge)
        assert b"app/sensibo/morphe/key/ScheduleEditor" in after.read(bridge)
        dexes = [after.read(path) for path in after.namelist() if path.endswith(".dex")]
        for name in ("ScheduleEditor", "ScheduleAlarms", "ScheduleTransport", "SettingsBridge", "PowerBridge"):
            descriptor = f"Lapp/sensibo/morphe/key/{name};".encode()
            assert any(descriptor in file for file in dexes), name
    print("Schedule instructions verified. Flutter and Settings preserved. Extended JNI bridge linked.")


if __name__ == "__main__":
    verify(*sys.argv[1:])
