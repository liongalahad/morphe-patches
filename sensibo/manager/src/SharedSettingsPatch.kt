package app.sensibo.morphe.schedule

import app.morphe.patcher.extensions.InstructionExtensions.addInstruction
import app.morphe.patcher.patch.PatchException
import app.morphe.patcher.patch.document
import app.morphe.patcher.patch.mutableClassDefBy
import app.morphe.patcher.patch.patch
import app.morphe.patcher.patch.resourceFile
import com.android.tools.smali.dexlib2.Opcode
import java.nio.ByteBuffer
import java.nio.ByteOrder

private const val namespace = "http://schemas.android.com/apk/res/android"
private const val pageName = "app.sensibo.morphe.key.MorpheSettings"

internal val sharedSettings = patch {
    extendWith("extensions/credential.mpe")
    execute {
        val library = sensiboLibrary()
        val bytes = library.readBytes()
        val digest = stockDigest(bytes)
        if (digest != stock && digest != half) throw PatchException("Use original Sensibo 3.8.24 (6029).")
        val elf = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN)
        val edits = editTable("settings.bin")
        for ((site, data) in edits) data.copyInto(bytes, site)
        val end = edits.maxOf { (site, data) -> site + data.size }
        for (offset in listOf(0xd0, 0xd8)) {
            elf.putLong(offset, maxOf(elf.getLong(offset), (end - 0x5a0000).toLong()))
        }
        elf.putLong(0x110, maxOf(elf.getLong(0x110), 0x88))
        library.writeBytes(bytes)

        val bridgeLibrary = resourceFile("lib/arm64-v8a/libmorphe_sensibo_api_keys.so", copy = false)
        bridgeLibrary.parentFile?.mkdirs()
        input("libmorphe_sensibo_api_keys.so").use { source -> bridgeLibrary.outputStream().use(source::copyTo) }
        val main = mutableClassDefBy("Lcom/sensibo/app/MainActivity;")
        val constructor = main.methods.single { it.name == "<init>" && it.parameterTypes.isEmpty() }
        val instructions = constructor.implementation!!.instructions
        check(instructions.last().opcode == Opcode.RETURN_VOID)
        constructor.addInstruction(instructions.size - 1,
            "invoke-static/range {p0 .. p0}, Lapp/sensibo/morphe/key/MorpheSettings;->attach(Landroid/app/Activity;)V")
        val flutterActivity = mutableClassDefBy(main.superclass!!)
        for ((lifecycle, callback) in listOf("onStart" to "start", "onResume" to "resume", "onStop" to "stop")) {
            val method = flutterActivity.methods.single {
                it.name == lifecycle && it.returnType == "V" && it.parameterTypes.isEmpty()
            }
            method.addInstruction(0, "invoke-static/range {p0 .. p0}, Lapp/sensibo/morphe/key/BatteryPrompt;->$callback(Landroid/app/Activity;)V")
        }
        for ((event, callback) in listOf("onResume" to "resume", "onStop" to "stop")) {
            val method = flutterActivity.methods.single {
                it.name == event && it.returnType == "V" && it.parameterTypes.isEmpty()
            }
            method.addInstruction(0,
                "invoke-static/range {p0 .. p0}, Lapp/sensibo/morphe/key/NativeApiKeys;->$callback(Landroid/app/Activity;)V")
        }
        document("AndroidManifest.xml").use { document ->
            val application = document.getElementsByTagName("application").item(0)
            val activity = document.createElement("activity")
            activity.setAttributeNS(namespace, "android:name", pageName)
            activity.setAttributeNS(namespace, "android:exported", "false")
            activity.setAttributeNS(namespace, "android:label", "Morphe")
            activity.setAttributeNS(namespace, "android:theme", "@android:style/Theme.Material.NoActionBar")
            application.appendChild(activity)
        }

        val asset = resourceFile("assets/flutter_assets/lib/assets/images/morphe_settings.svg", copy = false)
        asset.parentFile?.mkdirs()
        input("morphe_settings.svg").use { source -> asset.outputStream().use(source::copyTo) }
    }
    finalize { patchNativeApiKeys() }
}
