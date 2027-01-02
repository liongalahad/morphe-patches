# Sensibo Climate React for Morphe

This build targets com.sensibo.app 3.8.24 (6029), ARM64, Android 12L or later. Use the full [Sensibo 3.8.24 (6029) ARM64 XAPK](https://d.apkpure.net/b/XAPK/com.sensibo.app?versionCode=6029&nc=arm64-v8a&sv=26), an archive containing the original APK splits, or an original APK that includes `lib/arm64-v8a/libapp.so`. Select the complete file in Morphe Manager. APKPure also offers an `armeabi-v7a` variant with the same version and build number. The included Manager bundle contains three selectable entries.

* **0.5°C Climate React slider** changes Celsius slider increments and the permitted temperature gap to 0.5°C. The automation extension is absent when this patch runs alone.
* **enable climate react premium features** provides local power sync, scheduled Climate React and geofence actions with the user's API key. This entry also installs the Morphe settings row, API key editor, logger and schedule alarm integration. The account subscription and service entitlements are unchanged.
* **Phone Auto Off** runs the existing Sensibo Auto Off controls with a recurring timer on the phone. It can be selected on its own and uses the same secure key store as the Climate React extension.

The published bundle contains patches. Obtain original APKs separately. Install over an existing app only if Android accepts the signing identity. Use a supported Morphe Manager version for the combined bundle.

## Usage and limitations

Open Settings → Morphe → Sensibo API key to use Sensibo’s native key manager with your existing Sensibo login. Each entry shows its name above six dots. Tap its eye button to view the key in a protected dialog, then tap **Hide** to mask it again. Tap the empty circle beneath the name, then confirm **Use key** to save it for Morphe on this phone. A green check marks the active key. Its name also appears under **Sensibo API key** in Morphe settings. For older selections, the setting shows a masked identifier until the matching entry appears in the key list. The native **+** button can create a key in your Sensibo account. Select it after it appears in the list if you want to use it locally. The **Clear saved API key** button at the bottom of the picker removes the local selection after confirmation. Both Back controls return directly to the Morphe settings page you opened the picker from. The selected key is stored with Android Keystore and never passed to the clipboard.

In a device's geofencing screen select Turn on Climate React on arrival, Turn off Climate React when everyone leaves, or both. The app's global geofencing and location permissions still need to be enabled for real events. No additional alarm grant is required for geofencing. The native controller submits location events. This extension reads the fence identifier and action after a successful response. It checks device location and occupancy before changing smart mode. Unknown occupancy, a different location, unconfirmed success or a missing key suppresses commands. If someone is still home when the phone exits, the in-process listener waits for a matching update and rechecks the household. The wait is lost if Android kills that process. Delivery depends on Android, the native event, the API and network availability. Devices with native support retain the native save operation.

The schedule editor uses native controls and local alarm execution for Climate React. Timed actions may need Alarms & reminders. The menu shows Phone schedules only if there are older standalone rules. Existing standalone phone schedules continue to work.

Any local automation that needs a key prompts when you try to activate it without one. Choose **Open API key settings**, select a key (or create one with **+**), then enable the automation again. **Cancel** or Back leaves it off. You can also select a key under Settings → Morphe → Sensibo API key. Then open a device’s Auto Off card, enable Auto Off and select the hours and minutes. The original picker saves after you finish adjusting it. The timer resets for each observed power-on cycle. If the AC is already running when you enable Auto Off or change the duration, the new delay starts when you save. At expiry, the phone disables Climate React, confirms the same AC cycle is still on, and sends the off command. Turn off the switch on the same screen to cancel future checks.

Auto Off depends on Sensibo’s recorded AC state, the stored API key, a network connection and Android alarm delivery. Alarms & reminders improves timing. Android may batch alarms while the phone is idle or stop them when the app is force-stopped. The patch restores future checks after reboot and package update. If permission recovery finds a missed check, polling resumes at its regular interval and skips any Auto Off deadline that already passed. A normally delivered check still honors the original 30-minute lateness limit. The one-time Timer feature is separate.

## Background permissions

Each time you enable local power sync, a Climate React schedule, a geofence action or Phone Auto Off, Sensibo recommends Unrestricted battery usage if battery optimization or background restriction is active. A schedule or Phone Auto Off can offer Alarms & reminders once Android confirms that battery usage is Unrestricted and precise alarm access is still denied. Sensibo checks both settings when you return from the battery settings opened by the prompt. Backing out of the battery prompt or returning without selecting Unrestricted ends the current permission flow. A later activation can ask again. Pressing Not now suppresses that specific recommendation until Sensibo sees the permission enabled. If the permission is later revoked, the recommendation can appear again.

Open Settings → Morphe → Background permissions anytime to review both current statuses. A green tick means Unrestricted or Allowed, a red X flags a setting that needs attention, and a gray dash means the status is unavailable. Each row also shows the written status. Tap App battery usage or Alarms & reminders to open the corresponding Android settings page. On phones that need an extra step, the battery link opens Sensibo's App info and explains where to find App battery usage. The statuses refresh when you return. An exact-alarm grant, a battery exemption change, or a return to Sensibo refreshes future phone alarms at their existing times. The refresh uses the same alarm identity, skips past schedule occurrences and does not send AC commands. Android controls the permissions and background execution.

## Build

Use the [repository build](../README.md#build-the-combined-bundle). Sensibo's three entries target the ARM64 split and check the original library before applying assembly edits. The small replacement tables in `manager/assets/` are text records compiled into binary patch data.

The earlier custom power-sync, logging and legacy schedule code is present in `manager/legacy/` as Smali assembled at build time. The original Java source is incomplete. The Smali contains only the custom extension's classes and uses public Android and Java APIs. The newer shared settings, geofence, schedule editor and Phone Auto Off code is built from Java, C, assembly and Kotlin sources.

## Checks

With Unicorn 2 for Python and org.json for Java, run

    bash manager/test/run.sh "$DESKTOP" "$JSON_JAR" split_config.arm64_v8a.apk slider.apk automation.apk combined.apk

The test suite compares the patch combinations, executes AArch64 fixtures, checks DEX links and runs simulated event, key, schedule, alarm and logger tests. No fake location or live AC command is sent by these tests. Actual physical geofence transitions and end-to-end last-person delivery require a live test. Morphe Desktop was used for applying the bundle. Morphe Manager acceptance is a separate release check.

To check the Auto Off route in the final combined and standalone builds, run

    python manager/test/verify_key_route.py combined.apk
    python manager/test/verify_native_api_keys.py
    python manager/test/verify_auto_off.py combined.apk
    python manager/test/verify_auto_off.py auto-off-only.apk
    python manager/test/verify_auto_off_alarms.py "$JSON_JAR"
    javac -cp "$JSON_JAR" -d /tmp/sensibo-auto-off manager/auto-off/AutoOffCycle.java manager/test/AutoOffCycleTest.java
    java -ea -cp "/tmp/sensibo-auto-off:$JSON_JAR" app.sensibo.morphe.key.AutoOffCycleTest

The timing fixtures simulate off/on transitions, overlapping and missing history, invalid rows, expiry, and command failure. They exercise the request order and verify that a detected new power cycle skips the power-off write.
