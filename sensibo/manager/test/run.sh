#!/usr/bin/env bash
# Run from the project root. Python needs unicorn 2 and Java needs org.json.
set -euo pipefail
if [ "$#" != 6 ]; then
    echo 'Arguments: desktop.jar json.jar stock-arm64.apk slider-only.apk automation-only.apk both.apk' >&2
    exit 2
fi
desktop=$(realpath "$1")
json=$(realpath "$2")
testdir=$(mktemp -d)
trap 'rm -rf "$testdir"' EXIT
export PYTHONDONTWRITEBYTECODE=1
python manager/test/matrix.py "$3" "$4" "$5" "$6"
python manager/test/verify_native_api_keys.py
python manager/test/geo_flow.py "$json"
for apk in "$5" "$6"; do
    python manager/test/verify_key_route.py "$apk"
    python manager/test/verify_geo.py "$apk"
    python schedule-settings/test/verify_routes.py "$apk"
done
python - "$6" "$3" <<'PY'
import sys
s=open('test.py').read()
s=s[:s.index('new=read_library')]+'''new=read_library(sys.argv[1])
old=read_library(sys.argv[2])
stock=old
'''+s[s.index("print('Regression:"):]
exec(s)
PY
javac -cp "$json:$desktop" -d "$testdir" schedule-settings/src/*.java \
    schedule-settings/diagnostics/{LogEvent,PhoneScheduleWindow}.java schedule-settings/test/*.java manager/test/VerifyManagerDex.java
for t in schedule.LocalRowTest schedule.ScheduleRuleTest key.DiagnosticsTest; do
    java -ea -cp "$testdir:$json" app.sensibo.morphe.$t
done
for apk in "$5" "$6"; do java -ea -cp "$testdir:$desktop" VerifyManagerDex "$apk"; done
python manager/test/verify_auto_off_alarms.py "$json"
cd schedule-settings
python test/verify_timed.py "$json"
python test/verify_prompt.py
