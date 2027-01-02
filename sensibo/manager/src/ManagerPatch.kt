package app.sensibo.morphe.schedule

import app.morphe.patcher.extensions.InstructionExtensions.addInstruction
import app.morphe.patcher.extensions.InstructionExtensions.addInstructionsWithLabels
import app.morphe.patcher.patch.ApkFileType
import app.morphe.patcher.patch.AppTarget
import app.morphe.patcher.patch.Compatibility
import app.morphe.patcher.patch.PatchException
import app.morphe.patcher.patch.SupportedAbi
import app.morphe.patcher.patch.mutableClassDefBy
import app.morphe.patcher.patch.patch
import app.morphe.patcher.patch.resourceFile
import app.morphe.patcher.util.smali.ExternalLabel
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.security.MessageDigest

import app.morphe.patcher.patch.document
import com.android.tools.smali.dexlib2.Opcode
import com.android.tools.smali.dexlib2.iface.instruction.OneRegisterInstruction
import com.android.tools.smali.dexlib2.iface.instruction.ReferenceInstruction
import com.android.tools.smali.dexlib2.iface.reference.MethodReference
import java.io.DataInputStream
private const val editor = "Lapp/sensibo/morphe/key/ScheduleEditor;"
private const val namespace = "http://schemas.android.com/apk/res/android"
private const val bridge = "Lapp/sensibo/morphe/key/SettingsBridge;"
private const val activity = "Landroid/app/Activity;"
internal const val stock = "179792a7ac91265ab631103c631f29fb5e34967ca48645557c9a092673872358"
internal const val half = "0402359030832ebb3b6d78995bc198420b198ce71c9205dc48d525342e92c93b"
internal val target = Compatibility(name = "Sensibo", packageName = "com.sensibo.app",
    apkFileType = ApkFileType.XAPK,
    targets = listOf(AppTarget("3.8.24", mapOf(SupportedAbi.ARM64_V8A to 6029))))
private val loader = object {}.javaClass.classLoader
internal fun input(name: String) = loader.getResourceAsStream("extensions/$name")!!
internal fun editTable(name: String): List<Pair<Int, ByteArray>> = DataInputStream(input(name)).use { data ->
    val edits = mutableListOf<Pair<Int, ByteArray>>()
    while (data.available() > 0) {
        val address = data.readInt()
        val value = ByteArray(data.readInt())
        data.readFully(value)
        edits.add(address to value)
    }
    edits
}

internal fun stockDigest(bytes: ByteArray): String {
    fun digest(input: ByteArray) =
        MessageDigest.getInstance("SHA-256").digest(input).joinToString("") { "%02x".format(it.toInt() and 255) }
    val elf = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN)
    val hasAutoOff = autoOffEdits.all { (site, _, new) -> elf.getInt(site) == new }
    val hasSettings = elf.getInt(0xd040a4) == 0x14074dd7
    if (!hasAutoOff && !hasSettings) return digest(bytes)
    val baseline = bytes.copyOf()
    val normalized = ByteBuffer.wrap(baseline).order(ByteOrder.LITTLE_ENDIAN)
    if (hasAutoOff) {
        val code = autoOffCode
        check(bytes.sliceArray(0xedf000 until 0xedf000 + code.size).contentEquals(code))
        autoOffEdits.forEach { (site, old, _) -> normalized.putInt(site, old) }
        baseline.fill(0, 0xedf000, 0xedf000 + code.size)
    }
    if (hasSettings) {
        for ((site, code) in editTable("settings.bin")) {
            check(bytes.sliceArray(site until site + code.size).contentEquals(code))
            if (site == 0xd040a4) normalized.putInt(site, 0xaa0203e0u.toInt())
            else baseline.fill(0, site, site + code.size)
        }
    }
    normalized.putLong(0x110, 0x68)
    fun withTextSize(size: Long): String {
        for (offset in listOf(0xd0, 0xd8)) normalized.putLong(offset, size)
        return digest(baseline)
    }
    val stockHash = withTextSize(0x9361d0)
    return if (stockHash == stock) stockHash else withTextSize(0x937348)
}

internal fun sensiboLibrary(): java.io.File =
    resourceFile("lib/arm64-v8a/libapp.so").also { library ->
        if (!library.isFile) throw PatchException(
            "The ARM64 library is missing. Select the full Sensibo 3.8.24 (6029) arm64-v8a XAPK " +
                "from APKPure or an original APK that includes lib/arm64-v8a/libapp.so."
        )
    }

private fun nativeChanges(automation: Boolean) {
    val library = sensiboLibrary()
    val bytes = library.readBytes()
    val hash = stockDigest(bytes)
    if (hash != stock && !(automation && hash == half))
        throw PatchException("Unsupported Sensibo ARM64 library. Use unmodified 3.8.24 (6029).")
    val elf = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN)
    val priorTextSize = elf.getLong(0xd0)
    val priorDataSize = elf.getLong(0x110)
    for ((address, value) in editTable(if (automation) "automation.bin" else "slider.bin")) {
        value.copyInto(bytes, address)
    }
    var end = 0xed7348
    if (automation) {
        val code = input("schedule-editor.bin").use { it.readBytes() }
        end = 0xed9000 + code.size
        check(end < 0xee0000 && (0xed9000 until end).all { bytes[it] == 0.toByte() })
        for ((site, expected, replacement) in scheduleEdits) {
            check(elf.getInt(site) == expected) { "Unexpected instruction at 0x${site.toString(16)}" }
            elf.putInt(site, replacement)
        }
        code.copyInto(bytes, 0xed9000)
    }
    for (offset in listOf(0xd0,0xd8)) elf.putLong(offset, maxOf(priorTextSize, (end - 0x5a0000).toLong()))
    elf.putLong(0x110, maxOf(priorDataSize, elf.getLong(0x110)))
    library.writeBytes(bytes)
}

@Suppress("unused")
val slider = patch(name = "0.5°C Climate React slider",
    description = "Step the Celsius sliders by 0.5°C and allow a 0.5°C gap between thresholds.") {
    compatibleWith(target)
    execute { nativeChanges(false) }
}

@Suppress("unused")
val features = patch(name = "enable climate react premium features",
    description = "Adds local power sync, scheduled actions and geofencing using your Sensibo API key. Requires Android 12L or newer.") {
    compatibleWith(target)
    dependsOn(sharedSettings)
    extendWith("extensions/legacy.mpe")
    extendWith("extensions/schedule-editor.mpe")
    execute {
        val so = resourceFile("lib/arm64-v8a/libmorphe_sensibo_sync.so", copy = false)
        so.parentFile?.mkdirs()
        so.writeBytes(input("libmorphe_sensibo_sync.so").use { it.readBytes() })
        val applicationClass = mutableClassDefBy("Lcom/sensibo/app/MainApplication;")
        val init = applicationClass.methods.single { it.name == "<init>" && it.parameterTypes.isEmpty() }
        check(init.implementation!!.instructions.last().opcode == Opcode.RETURN_VOID)
        init.addInstruction(init.implementation!!.instructions.size - 1,
            "invoke-static/range {p0 .. p0}, Lapp/sensibo/morphe/key/Geo;->init(Landroid/app/Application;)V")
        val main = mutableClassDefBy("Lcom/sensibo/app/MainActivity;")
        val constructor = main.methods.single { it.name == "<init>" && it.parameterTypes.isEmpty() }
        val original = constructor.implementation!!.instructions.toList()
        val returns = original.indices.filter { original[it].opcode == Opcode.RETURN_VOID }
        check(returns == listOf(original.lastIndex))
        constructor.addInstruction(
            returns.single(),
            "invoke-static/range {p0 .. p0}, $bridge->attach($activity)V",
        )

        constructor.addInstruction(returns.single(), "invoke-static/range {p0 .. p0}, Lapp/sensibo/morphe/key/PowerBridge;->attach(Landroid/app/Activity;)V")
        val flutterActivity = mutableClassDefBy(main.superclass!!)
        for (lifecycle in listOf("onStart", "onStop")) {
            val method = flutterActivity.methods.single {
                it.name == lifecycle && it.returnType == "V" && it.parameterTypes.isEmpty()
            }
            method.addInstruction(0, "invoke-static/range {p0 .. p0}, $bridge->$lifecycle($activity)V")
        }

        val flutterJni = mutableClassDefBy("Lio/flutter/embedding/engine/FlutterJNI;")
        val dispatch = flutterJni.methods.single {
            it.name == "handlePlatformMessage" && it.returnType == "V" &&
                    it.parameterTypes.map(CharSequence::toString) ==
                    listOf("Ljava/lang/String;", "Ljava/nio/ByteBuffer;", "I", "J")
        }
        dispatch.addInstruction(
            0,
            "invoke-static/range {p1 .. p2}, $bridge->onMessage(Ljava/lang/String;Ljava/nio/ByteBuffer;)V",
        )
        document("AndroidManifest.xml").use { document ->
            val application = document.getElementsByTagName("application").item(0)
            fun tag(node: org.w3c.dom.Node, tagName: String, value: String): org.w3c.dom.Element {
                val tag = document.createElement(tagName)
                tag.setAttributeNS(namespace, "android:name", value)
                node.appendChild(tag)
                return tag
            }
            val receiver = tag(application, "receiver", "app.sensibo.morphe.key.ReactAlarm")
            receiver.setAttributeNS(namespace, "android:exported", "false")
            val filter = document.createElement("intent-filter")
            receiver.appendChild(filter)
            for (action in listOf("android.intent.action.BOOT_COMPLETED", "android.intent.action.MY_PACKAGE_REPLACED",
                "android.intent.action.TIME_SET","android.intent.action.TIMEZONE_CHANGED",
                "android.app.action.SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED")) tag(filter,"action",action)
        }

        val power = mutableClassDefBy("Lapp/sensibo/morphe/key/PowerBridge;")
        val callback = power.methods.single { it.name == "setting" }
        // The first commit persists the enable branch. The later commit removes the switch.
        val instructions = callback.implementation!!.instructions.toList()
        fun isEditCall(index: Int, name: String): Boolean {
            val ref = (instructions[index] as? ReferenceInstruction)?.reference as? MethodReference
            return ref?.definingClass == "Landroid/content/SharedPreferences\$Editor;" && ref.name == name
        }
        val put = instructions.indices.single { isEditCall(it, "putLong") }
        val commit = put + 2
        check(isEditCall(commit, "commit"))
        val result = instructions[commit + 1] as OneRegisterInstruction
        val branch = instructions[commit + 2] as OneRegisterInstruction
        check(result.opcode == Opcode.MOVE_RESULT && branch.opcode == Opcode.IF_NEZ &&
                result.registerA == branch.registerA)
        callback.addInstructionsWithLabels(
            commit + 2,
            """
                if-eqz v${result.registerA}, :commitResult
                invoke-static {}, Lapp/sensibo/morphe/key/BatteryPrompt;->activated()V
            """,
            ExternalLabel("commitResult", instructions[commit + 2]),
        )
        val first = callback.implementation!!.instructions.first()
        callback.addInstructionsWithLabels(
            0,
            """
                move/from16 v1, p1
                const/16 v0, 0xa
                if-lt v1, v0, :original
                invoke-static/range {p0 .. p1}, $editor->setting(Ljava/lang/String;I)Z
                move-result v0
                return v0
            """,
            ExternalLabel("original", first),
        )
        callback.addInstruction(0, "invoke-static/range {p0 .. p1}, Lapp/sensibo/morphe/key/Telemetry;->powerOpt(Ljava/lang/String;I)V")
        addDiagnostics()
    }
    // Run after all execute blocks so either patch can be selected first.
    finalize { nativeChanges(true) }
}
