package app.sensibo.morphe.schedule

import app.morphe.patcher.extensions.InstructionExtensions.addInstruction
import app.morphe.patcher.extensions.InstructionExtensions.addInstructionsWithLabels
import app.morphe.patcher.util.smali.ExternalLabel
import app.morphe.patcher.extensions.InstructionExtensions.addInstructions
import app.morphe.patcher.extensions.InstructionExtensions.replaceInstruction
import app.morphe.patcher.patch.mutableClassDefBy
import com.android.tools.smali.dexlib2.Opcode
import com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction
import com.android.tools.smali.dexlib2.iface.instruction.formats.Instruction35c
import com.android.tools.smali.dexlib2.iface.reference.MethodReference

private const val key = "Lapp/sensibo/morphe/key/"
private const val telemetry = "${key}Telemetry;"
private const val activity = "Landroid/app/Activity;"
private const val context = "Landroid/content/Context;"
private const val string = "Ljava/lang/String;"

internal fun addDiagnostics() {
    val credential = mutableClassDefBy("${key}CredentialStore;")
    for ((name, event) in listOf("save" to "keySaved", "clear" to "keyCleared")) {
        val method = credential.methods.single { it.name == name }
        val returns = method.implementation!!.instructions.withIndex()
            .filter { it.value.opcode == Opcode.RETURN_VOID }.map { it.index }
        check(returns.isNotEmpty())
        for (index in returns.asReversed()) {
            method.replaceInstruction(index, "invoke-static {}, $telemetry->$event()V")
            method.addInstruction(index + 1, "return-void")
        }
    }

    // The legacy overlay and AlarmManager rules are independent of the stock editor.
    // Keep the old alarm receiver/storage and disable only Android overlay activation.
    mutableClassDefBy("${key}InlineReact;").methods.single { it.name == "route" }
        .addInstruction(0, "return-void")

    val alarm = mutableClassDefBy("${key}ReactAlarm;")
    alarm.methods.single { it.name == "onReceive" }.addInstruction(
        0, "invoke-static/range {p1 .. p1}, $telemetry->legacyAlarm($context)V",
    )
    val receive = alarm.methods.single { it.name == "onReceive" }
    receive.addInstructionsWithLabels(0, """
        invoke-static/range {p0 .. p2}, ${key}ScheduleAlarms;->receive(Landroid/content/BroadcastReceiver;Landroid/content/Context;Landroid/content/Intent;)Z
        move-result v0
        if-eqz v0, :legacy
        return-void
    """, ExternalLabel("legacy", receive.implementation!!.instructions.first()))
    val arm = alarm.methods.single { it.name == "arm" }
    val returned = arm.implementation!!.instructions.withIndex().single { it.value.opcode == Opcode.RETURN_VOID }
    arm.replaceInstruction(returned.index, "invoke-static {}, $telemetry->legacyArm()V")
    arm.addInstruction(returned.index + 1, "return-void")

    val logger = mutableClassDefBy("${key}SyncLog;")
    for ((methodName, code) in listOf(
        "note" to "invoke-static/range {p0 .. p0}, $telemetry->legacyNote($string)V",
        "device" to "invoke-static/range {p0 .. p1}, $telemetry->legacyDevice($string$string)V",
    )) {
        logger.methods.single { it.name == methodName }.addInstructions(0, "$code\nreturn-void")
    }

    mutableClassDefBy("${key}LogView;").methods.single { it.name == "show" }.addInstructions(
        0, "invoke-static/range {p0 .. p0}, $telemetry->showLog($activity)V\nreturn-void",
    )

    val power = mutableClassDefBy("${key}PowerListener;")
    val geo = "${key}Geo;"
    power.methods.single { it.name == "changed" }.addInstruction(0,
        "invoke-static/range {p1 .. p1}, $geo->changed(Lorg/json/JSONObject;)V")
    val enabled = mutableClassDefBy("${key}PowerBridge;").methods.single { it.name == "anyEnabled" }
    check(enabled.implementation!!.registerCount > 1)
    enabled.addInstructionsWithLabels(0, """
        invoke-static {}, $geo->watching()Z
        move-result v0
        if-eqz v0, :normal
        return v0
    """, ExternalLabel("normal", enabled.implementation!!.instructions.first()))
    power.methods.single { it.name == "refresh" }.addInstruction(0, "invoke-static {}, $telemetry->powerRefresh()V")
    power.methods.single { it.name == "history" }.addInstruction(
        0, "invoke-static/range {p1 .. p1}, $telemetry->powerHistory($string)V",
    )
    val toggle = power.methods.single { it.name == "putEnabled" }
    check(toggle.parameterTypes.map(CharSequence::toString) == listOf(string, string, "J", "J", "Z", string))
    toggle.addInstructions(0, """
        invoke-static/range {p1 .. p1}, $telemetry->powerToggle($string)V
        invoke-static/range {p7 .. p7}, $telemetry->powerToggleRequested(Z)V
    """)
}
