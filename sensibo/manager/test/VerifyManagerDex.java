import com.android.tools.smali.dexlib2.DexFileFactory;
import com.android.tools.smali.dexlib2.Opcode;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.iface.Method;
import com.android.tools.smali.dexlib2.iface.instruction.Instruction;
import com.android.tools.smali.dexlib2.iface.instruction.OffsetInstruction;
import com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction;
import com.android.tools.smali.dexlib2.iface.reference.MethodReference;
import com.android.tools.smali.dexlib2.iface.reference.StringReference;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

public final class VerifyManagerDex {
    private static final String PREFIX = "Lapp/sensibo/morphe/key/";

    public static void main(String[] args) throws Exception {
        Map<String, Method> apk = methods(args[0]);
        requireCalls(apk.get("BatteryPrompt.launchBatterySettings"), "Landroid/app/Activity;.startActivity");
        requireCalls(apk.get("BatteryPrompt.openAlarmSettings"), "Landroid/app/Activity;.startActivity");
        requireCalls(apk.get("MorpheSettings.addPermissionRows"), "MorpheSettings.permissionRow");
        requireCalls(apk.get("MorpheSettings.showPermissionStatus"),
                "Landroid/widget/TextView;.setText", "Landroid/widget/TextView;.setCompoundDrawablesRelative",
                "Landroid/view/View;.setContentDescription", "MorpheSettings$PermissionIcon.<init>");
        requireCalls(apk.get("MorpheSettings$PermissionIcon.draw"),
                "Landroid/graphics/Canvas;.drawCircle", "Landroid/graphics/Canvas;.drawPath");
        assert apk.values().stream().filter(method -> method.getName().startsWith("lambda$addPermissionRows"))
                .anyMatch(method -> {
                    var calls = instructions(method).stream()
                            .filter(i -> i instanceof ReferenceInstruction r && r.getReference() instanceof MethodReference)
                            .map(i -> (MethodReference) ((ReferenceInstruction) i).getReference())
                            .map(call -> simple(call.getDefiningClass()) + "." + call.getName()).toList();
                    return calls.contains("BatteryPrompt.batteryState")
                            && calls.contains("BatteryPrompt.exactAlarmsAllowed")
                            && calls.contains("BatteryPrompt$PermissionIndicator.forAlarm")
                            && calls.stream().filter("MorpheSettings.showPermissionStatus"::equals).count() == 2;
                }) : "Permission refresh must update both statuses";
        requireCalls(apk.get("MorpheSettings.onCreate"), "MorpheSettings.addPermissionRows");
        assert instructions(apk.get("MorpheSettings.onCreate")).stream().anyMatch(i ->
                i instanceof ReferenceInstruction r && r.getReference() instanceof StringReference name
                && name.getString().equals("Background permissions"));
        requireCalls(apk.get("MorpheSettings.onResume"), "Ljava/lang/Runnable;.run", "AlarmPermissions.refresh");
        requireCalls(apk.get("BatteryPrompt.resume"), "AlarmPermissions.refresh");
        requireCalls(apk.get("AlarmPermissions.exactAlarmsAllowed"), "Landroid/app/AlarmManager;.canScheduleExactAlarms");
        requireCalls(apk.get("MorpheSettings.onWindowFocusChanged"), "Ljava/lang/Runnable;.run");
        requireCalls(apk.get("MorpheSettings.attach"), "NativeApiKeys.attach");
        requireCalls(apk.get("NativeApiKeys.resume"), "ActiveKey.refresh");
        assert instructions(apk.get("NativeApiKeys.attach")).stream()
                .noneMatch(i -> i instanceof ReferenceInstruction r && r.getReference() instanceof MethodReference m
                        && simple(m.getDefiningClass()).equals("ActiveKey")) : "Activity constructor must not load settings";
        requireCalls(apk.get("MorpheSettings.onCreate"), "NativeApiKeys.open");
        requireCalls(apk.get("MorpheRoot.show"), "ActiveKey.refresh", "Landroid/app/Dialog;.show");
        requireCalls(apk.get("NativeApiKeys.enter"), "MorpheRoot.dispatch");
        requireCalls(apk.get("NativeApiKeys.revealWhenReady"), "MorpheRoot.afterPickerFrame");
        requireCalls(apk.get("NativeApiKeys.open"), "Landroid/app/Activity;.startActivity");
        requireCalls(apk.get("KeyDialog.create"), "KeyDialog.label", "KeyDialog.button", "KeyDialog.rounded",
                "Landroid/widget/ScrollView;.addView");
        requireCalls(apk.get("NativeApiKeys.present"), "KeyDialog.create", "Landroid/view/Window;.addFlags");
        requireCalls(apk.get("NativeApiKeys.updateFooter"), "KeyPickerFooter.show", "CredentialStore.isSet");
        requireCalls(apk.get("NativeApiKeys.routeChanged"), "Landroid/os/Handler;.post");
        assert instructions(apk.get("MorpheSettings.onCreate")).stream().noneMatch(i ->
                i instanceof ReferenceInstruction r && r.getReference() instanceof StringReference name
                && name.getString().equals("Clear saved API key"));
        requireCalls(apk.get("NativeApiKeys.clear"), "KeyDialog.create");
        requireCalls(apk.get("MorpheSettings.refreshKeyStatus"), "ActiveKey.refresh", "Landroid/widget/TextView;.setText");
        requireCalls(apk.get("NativeApiKeys.matches"), "NativeApiKeys.valid", "ActiveKey.match");
        requireCalls(apk.get("NativeApiKeys.offer"), "NativeApiKeys.valid", "Landroid/os/Handler;.post");
        assert apk.values().stream().filter(m -> m.getName().startsWith("lambda$present"))
            .flatMap(m -> instructions(m).stream())
            .anyMatch(i -> i instanceof ReferenceInstruction r && r.getReference() instanceof MethodReference ref
                && simple(ref.getDefiningClass()).equals("CredentialStore") && ref.getName().equals("save"));
        assert apk.values().stream()
            .filter(m -> m.getDefiningClass().contains("MorpheSettings") || m.getDefiningClass().contains("NativeApiKeys"))
            .filter(m -> m.getImplementation() != null)
            .flatMap(m -> instructions(m).stream())
            .noneMatch(i -> i instanceof ReferenceInstruction r && r.getReference() instanceof MethodReference ref
                    && ref.getDefiningClass().equals("Landroid/content/ClipboardManager;"));
        requireCalls(apk.get("ApiKeyRequirement.hasSelected"), "CredentialStore.isSet");
        requireCalls(apk.get("ApiKeyRequirement.require/2"), "ApiKeyRequirement.hasSelected", "NativeApiKeys.requestSelection");
        if (apk.containsKey("PhoneAutoOff.configure")) {
            requireCalls(apk.get("PhoneAutoOff.dispatch"), "ApiKeyRequirement.require");
            requireCalls(apk.get("PhoneAutoOff.configure"), "BatteryPrompt.timedActivated");
            requireCalls(apk.get("PhoneAutoOff.repair"), "PhoneAutoOff.arm", "AlarmPermissions.exactAlarmsAllowed");
        }
        if (args.length > 1 && args[1].equals("auto-off-only")) {
            assert !apk.containsKey("Geo.route");
            assert !apk.containsKey("ScheduleEditor.route");
            System.out.println("Auto Off-only DEX includes both permission links and its enable hook.");
            return;
        }
        requireCalls(apk.get("PowerBridge.setting"), "ApiKeyRequirement.require");
        requireCalls(apk.get("Geo.route"), "ApiKeyRequirement.require");
        requireCalls(apk.get("ScheduleEditor.setting"), "ScheduleEditor.requireAction");
        requireCalls(apk.get("ScheduleEditor.requireAction"), "ApiKeyRequirement.require", "ScheduleAlarms.cancel");
        requireCalls(apk.get("ScheduleEditor.route"), "ApiKeyRequirement.require");
        requireCalls(apk.get("Morphe.edit"), "SettingsBridge.watchLegacySwitch");
        requireCalls(apk.get("SettingsBridge.requireLegacy"), "ApiKeyRequirement.require", "ReactAlarm.arm");
        requireCalls(apk.get("Morphe.lambda$schedules$7$app-sensibo-morphe-key-Morphe"), "ApiKeyRequirement.require");
        Method overlay = apk.get("InlineReact.route");
        assert instructions(overlay).get(0).getOpcode() == Opcode.RETURN_VOID;
        Method settingsPage = apk.get("MorpheSettings.onCreate");
        requireCalls(settingsPage, "MorpheSettings$Additions.appendRows", "MorpheSettings.setContentView");
        requireCalls(apk.get("SettingsBridge$1.appendRows"), "Telemetry.addMorpheRow");
        Method rows=apk.get("LogPage.addRow/2");
        requireCalls(rows, "ReactAlarm.list", "Ljava/util/ArrayList;.isEmpty",
                "Landroid/view/ViewTreeObserver;.addOnWindowFocusChangeListener");
        assert apk.get("ReactAlarm.list").getReturnType().equals("Ljava/util/ArrayList;");
        for(String title:List.of("Logs","Phone schedules")) {
            assert instructions(rows).stream().anyMatch(i -> i instanceof ReferenceInstruction r &&
                    r.getReference() instanceof StringReference label && label.getString().equals(title));
        }
        requireCalls(apk.get("Telemetry.appStart"),"AlarmPrompt.start");
        requireCalls(apk.get("Telemetry.appStop"),"AlarmPrompt.stop");
        requireCalls(apk.get("ScheduleEditor.route"),"AlarmPrompt.forActivation","ScheduleExecutor.activate");
        requireCalls(apk.get("ScheduleExecutor.activate"),"AlarmPrompt.forActivation");
        requireCalls(apk.get("AlarmPrompt.forActivation"),"BatteryPrompt.forActivation");
        requireCalls(apk.get("ScheduleAlarms.lambda$receive$0"),"ScheduleAlarms.upgradeAlarms");
        requireCalls(apk.get("ScheduleAlarms.upgradeAlarms"),"ScheduleAlarms.refreshFuture","ReactAlarm.arm");
        requireCalls(apk.get("ScheduleAlarms.refreshFuture"),"ScheduleAlarms.alarm");
        requireCalls(apk.get("ScheduleAlarms.observePermissions"),"AlarmPermissions.observe");
        var promptMethods=apk.values().stream().filter(m -> simple(m.getDefiningClass()).equals("BatteryPrompt")).toList();
        for(String call:List.of("post","setNegativeButton","setPositiveButton","isIgnoringBatteryOptimizations","isBackgroundRestricted")) {
            assert promptMethods.stream().flatMap(m -> instructions(m).stream()).anyMatch(i ->
                i instanceof ReferenceInstruction r && r.getReference() instanceof MethodReference method &&
                method.getName().equals(call)) : call;
        }
        Method alarmLink=apk.get("BatteryPrompt.openAlarmSettings");
        requireCalls(alarmLink, "Landroid/app/Activity;.getPackageName", "Landroid/net/Uri;.fromParts",
                "Landroid/app/Activity;.startActivity");
        assert instructions(alarmLink).stream().anyMatch(i -> i instanceof ReferenceInstruction r &&
                r.getReference() instanceof StringReference val &&
                val.getString().equals("android.settings.REQUEST_SCHEDULE_EXACT_ALARM"));
        requireCalls(apk.get("Geo.execute"),"ScheduleTransport.locations","ScheduleTransport.geofenceToggle","GeoDecision.confirmed");
        requireCalls(apk.get("ScheduleEditor.route"),"Geo.route");
        requireCalls(apk.get("SettingsBridge.onStart"), "Telemetry.appStart", "ScheduleEditor.attach", "ScheduleAlarms.observePermissions");
        requireCalls(apk.get("SettingsBridge.onStop"), "Telemetry.appStop");
        requireCalls(apk.get("SettingsBridge.onMessage"), "Telemetry.route");
        requireCalls(apk.get("CredentialStore.save"), "Telemetry.keySaved");
        requireCalls(apk.get("CredentialStore.clear"), "Telemetry.keyCleared");
        requireCalls(apk.get("PowerBridge.setting"), "Telemetry.powerOpt", "ScheduleEditor.setting",
                "PowerBridge.preferences", "BatteryPrompt.activated");
        requireCalls(apk.get("Geo.route"), "BatteryPrompt.activated");
        var powerInstructions = instructions(apk.get("PowerBridge.setting"));
        int enable = -1, disable = -1, advice = -1;
        for (int index = 0; index < powerInstructions.size(); index++) {
            if (!(powerInstructions.get(index) instanceof ReferenceInstruction item)
                    || !(item.getReference() instanceof MethodReference call)) continue;
            if (call.getDefiningClass().equals("Landroid/content/SharedPreferences$Editor;")) {
                if (call.getName().equals("putLong")) enable = index;
                if (call.getName().equals("remove")) disable = index;
            }
            if (simple(call.getDefiningClass()).equals("BatteryPrompt") && call.getName().equals("activated")) advice = index;
        }
        assert enable >= 0 && advice == enable + 5 && disable > advice;
        var guard = (OffsetInstruction) powerInstructions.get(advice - 1);
        assert guard.getOpcode() == Opcode.IF_EQZ;
        assert guard.getCodeOffset() == guard.getCodeUnits() + powerInstructions.get(advice).getCodeUnits();
        assert powerInstructions.get(advice + 1).getOpcode() == Opcode.IF_NEZ;
        requireCalls(apk.get("ScheduleEditor.setting"), "Landroid/os/Process;.myTid",
                "Landroid/os/SystemClock;.elapsedRealtime");
        requireCalls(apk.get("PowerListener.history"), "Telemetry.powerHistory");
        requireCalls(apk.get("PowerListener.putEnabled"), "Telemetry.powerToggleRequested");
        requireCalls(apk.get("ReactAlarm.onReceive"), "ScheduleAlarms.receive", "Telemetry.legacyAlarm", "ReactAlarm.restore");
        requireCalls(apk.get("ScheduleEditor.route"), "ScheduleAlarms.get", "ScheduleAlarms.put");
        requireCalls(apk.get("ScheduleAlarms.put"), "ScheduleAlarms.alarm", "Landroid/content/SharedPreferences$Editor;.commit");
        requireCalls(apk.get("ScheduleAlarms.alarm"), "Landroid/app/AlarmManager;.cancel", "Landroid/app/AlarmManager;.setExactAndAllowWhileIdle", "Landroid/app/AlarmManager;.setAndAllowWhileIdle");
        requireCalls(apk.get("ScheduleExecutor.plan/3"), "ScheduleAlarms.beginPlan",
                "ScheduleAlarms.currentPlan","ScheduleAlarms.endPlan","ScheduleAlarms.retryPlan");
        for(String method:List.of("ScheduleAlarms.cloud","ScheduleAlarms.cancel")) {
            requireCalls(apk.get(method),"ScheduleAlarms.alarm","ScheduleAlarms.cancelPlan");
        }
        requireCalls(apk.get("ScheduleAlarms.cancelPlan"),"ScheduleAlarms.alarm");
        requireCalls(apk.get("SyncLog.note"), "Telemetry.legacyNote");
        requireCalls(apk.get("SyncLog.device"), "Telemetry.legacyDevice");
        requireCalls(apk.get("LogView.show"), "Telemetry.showLog");
        assert instructions(apk.get("SyncLog.note")).get(1).getOpcode() == Opcode.RETURN_VOID;
        assert instructions(apk.get("LogView.show")).get(1).getOpcode() == Opcode.RETURN_VOID;
        System.out.println("Actual DEX links settings, logger, stock editor, legacy alarm, and the successful power sync enable hook.");
    }

    private static Map<String, Method> methods(String apk) throws Exception {
        var container = DexFileFactory.loadDexContainer(new File(apk), Opcodes.getDefault());
        Map<String, Method> result = new HashMap<>();
        for (String entry : container.getDexEntryNames()) {
            for (var cls : container.getEntry(entry).getDexFile().getClasses()) {
                if (!cls.getType().startsWith(PREFIX)) continue;
                for (Method method : cls.getMethods()) {
                    String key=simple(method.getDefiningClass()) + "." + method.getName();
                    result.put(key,method);
                    result.put(key+"/"+method.getParameterTypes().size(),method);
                }
            }
        }
        return result;
    }

    private static List<Instruction> instructions(Method method) {
        List<Instruction> result = new ArrayList<>();
        method.getImplementation().getInstructions().forEach(result::add);
        return result;
    }

    private static String simple(String descriptor) {
        return descriptor.startsWith(PREFIX)
                ? descriptor.substring(PREFIX.length(), descriptor.length() - 1) : descriptor;
    }

    private static void requireCalls(Method method, String... names) {
        Set<String> targets = new HashSet<>();
        for (Instruction instruction : instructions(method)) {
            if (instruction instanceof ReferenceInstruction ref && ref.getReference() instanceof MethodReference call) {
                targets.add(simple(call.getDefiningClass()) + "." + call.getName());
            }
        }
        for (String name : names) assert targets.contains(name) : method + " missing " + name;
    }
}
