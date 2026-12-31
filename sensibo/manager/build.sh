#!/usr/bin/env bash
set -euo pipefail
if [[ $# != 6 ]]; then
    echo "Usage: bash build.sh morphe-desktop.jar android.jar d8.jar kotlin-compiler-directory smali-classpath output.mpp" >&2
    exit 2
fi
desktop=$(realpath "$1")
android=$(realpath "$2")
d8=$(realpath "$3")
compiler=$(realpath "$4")
smali_classpath=$5
output=$(realpath -m "$6")
base=$(cd "$(dirname "$0")" && pwd)
project="$base/../schedule-settings"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/credential" "$work/credential-dex" "$work/auto" "$work/auto-dex" "$work/stub" "$work/native" "$work/native-dex" "$work/patch-dex" "$work/patch/extensions"
tools=""
target=()
if [[ $(uname -m) != aarch64 ]]; then
    tools=aarch64-linux-gnu-
    target=(--target=aarch64-linux-gnu)
fi
jdk=$(dirname "$(dirname "$(realpath "$(command -v javac)")")")
clang "${target[@]}" -std=c11 -O2 -fno-strict-aliasing -fPIC -ffreestanding -fno-stack-protector -ffixed-x18 -fvisibility=hidden \
    -I"$jdk/include" -I"$jdk/include/linux" -c "$project/src/rows.c" -o "$work/bridge.o"
"${tools}as" "$project/../Sensibo-Morphe/power-sync/src/libdl-link-stub.S" -o "$work/libdl.o"
"${tools}ld" -shared -soname libdl.so "$work/libdl.o" -o "$work/libdl.so"
"${tools}ld" -shared -soname libmorphe_sensibo_sync.so -z max-page-size=16384 -z noexecstack \
    --hash-style=both "$work/bridge.o" "$work/libdl.so" \
    -o "$work/patch/extensions/libmorphe_sensibo_sync.so"

clang "${target[@]}" -std=c11 -O2 -fPIC -ffreestanding -fno-stack-protector -ffixed-x18 -fvisibility=hidden \
    -I"$jdk/include" -I"$jdk/include/linux" -c -mno-outline-atomics "$base/auto-off/bridge.c" -o "$work/auto-off.o"
"${tools}ld" -shared -soname libmorphe_sensibo_auto_off.so -z max-page-size=16384 -z noexecstack \
    --hash-style=both "$work/auto-off.o" "$work/libdl.so" \
    -o "$work/patch/extensions/libmorphe_sensibo_auto_off.so"
"${tools}as" "$base/auto-off/route.S" -o "$work/auto-off-route.o"
"${tools}ld" -T "$base/auto-off/route.ld" "$work/auto-off-route.o" -o "$work/auto-off-route.elf"
"${tools}objcopy" -O binary -j .text "$work/auto-off-route.elf" "$work/patch/extensions/auto-off-route.bin"
"${tools}nm" "$work/auto-off-route.elf" > "$work/auto-off.sym"
python "$base/auto-off/compile_edits.py" "$work"

clang "${target[@]}" -std=c11 -O2 -fPIC -ffreestanding -fno-stack-protector -ffixed-x18 -fvisibility=hidden \
    -I"$jdk/include" -I"$jdk/include/linux" -c -mno-outline-atomics "$base/api-keys/bridge.c" -o "$work/api-key.o"
"${tools}ld" -shared -soname libmorphe_sensibo_api_keys.so -z max-page-size=16384 -z noexecstack \
    --hash-style=both "$work/api-key.o" "$work/libdl.so" -o "$work/patch/extensions/libmorphe_sensibo_api_keys.so"
"${tools}as" "$base/api-keys/route.S" -o "$work/api-key-route.o"
"${tools}ld" -T "$base/api-keys/route.ld" "$work/api-key-route.o" -o "$work/api-key-route.elf"
"${tools}objcopy" -O binary -j .text "$work/api-key-route.elf" "$work/patch/extensions/api-key-route.bin"

credential="$base/../Sensibo-Morphe/key-settings/src"
javac --release 17 -classpath "$android" -d "$work/credential" "$credential/CredentialStore.java" "$base/android/"{MorpheSettings,MorpheUi,MorpheRoot,ActiveKey,ApiKeyRequirement,BatteryPrompt,AlarmPermissions,KeyDialog,KeyPickerFooter,NativeApiKeys}.java
jar cf "$work/credential.jar" -C "$work/credential" .
java -cp "$d8" com.android.tools.r8.D8 --min-api 32 --lib "$android" \
    --output "$work/credential-dex" "$work/credential.jar"
cp "$work/credential-dex/classes.dex" "$work/patch/extensions/credential.mpe"
javac --release 17 -classpath "$android:$work/credential" -d "$work/auto" "$base"/auto-off/*.java
jar cf "$work/auto.jar" -C "$work/auto" .
java -cp "$d8" com.android.tools.r8.D8 --min-api 32 --lib "$android" --classpath "$work/credential" \
    --output "$work/auto-dex" "$work/auto.jar"
cp "$work/auto-dex/classes.dex" "$work/patch/extensions/auto-off.mpe"

cat "$project/src/schedule-jni.S" "$base/src/geofence.S" > "$work/combined.S"
cat "$project/src/schedule-jni.ld" "$base/src/geofence.ld" > "$work/combined.ld"
"${tools}as" "$work/combined.S" -o "$work/schedule.o"
"${tools}ld" -T "$work/combined.ld" "$work/schedule.o" -o "$work/schedule.elf"
"${tools}objcopy" -O binary -j .text "$work/schedule.elf" "$work/patch/extensions/schedule-editor.bin"
"${tools}nm" "$work/schedule.elf" >"$work/schedule.sym"
python "$project/src/compile_edits.py" "$work" --geofence
python "$base/src/encode_edits.py" "$base/assets" "$work"
cp "$work/slider.bin" "$work/patch/extensions/"
python "$base/src/split_settings.py" "$work/automation.bin" "$work/patch/extensions"
java -cp "$smali_classpath" com.android.tools.smali.smali.Main assemble -a 32     -o "$work/patch/extensions/legacy.mpe" "$base/legacy"
cp "$base/../native-settings/assets/morphe_settings.svg" "$work/patch/extensions/"
javac --release 17 -classpath "$android" -d "$work/stub" "$project"/stubs/*.java
javac --release 17 -classpath "$android:$work/stub:$work/credential" -d "$work/native" "$project"/src/*.java "$project"/android/*.java "$project"/diagnostics/{LegacySchedules,LogEvent,PhoneScheduleWindow,Telemetry}.java "$base"/android/{SettingsBridge,LogPage}.java "$base/../Sensibo-Morphe/key-settings/src/"SettingsRoute.java
jar cf "$work/native.jar" -C "$work/native" .
java -cp "$d8" com.android.tools.r8.D8 --min-api 32 --lib "$android" --classpath "$work/stub" --classpath "$work/credential" \
    --output "$work/native-dex" "$work/native.jar"
cp "$work/native-dex/classes.dex" "$work/patch/extensions/schedule-editor.mpe"
java -cp "$compiler/*" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -no-stdlib -no-reflect \
    -jvm-target 11 -classpath "$desktop" -d "$work/patch" "$base"/src/*.kt "$work/ScheduleEdits.kt" "$work/AutoOffEdits.kt"
jar cf "$work/patch.jar" -C "$work/patch" app -C "$work/patch" META-INF
java -cp "$d8" com.android.tools.r8.D8 --min-api 26 --classpath "$desktop" \
    --output "$work/patch-dex" "$work/patch.jar"
printf '%s\n' 'Manifest-Version: 1.0' 'Name: Sensibo Climate React' \
    'Version: 6.0.0' 'Patcher-Version: 2.9.0' >"$work/MANIFEST.MF"
jar --create --file "$output" --manifest "$work/MANIFEST.MF" \
    -C "$work/patch" . -C "$work/patch-dex" classes.dex
