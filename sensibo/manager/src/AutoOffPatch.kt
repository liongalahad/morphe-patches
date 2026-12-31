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

private const val base = 0x5a0000
private const val cave = 0xedf000
private const val android = "http://schemas.android.com/apk/res/android"
private const val name = "app.sensibo.morphe.key.PhoneAutoOff"

internal val autoOffCode: ByteArray
    get() = input("auto-off-route.bin").use { it.readBytes() }

@Suppress("unused")
val autoOff = patch(name = "Phone Auto Off",
    description = "Adds a recurring phone-based Auto Off timer with your Sensibo API key. Turns off Climate React and the AC.") {
    compatibleWith(target)
    dependsOn(sharedSettings)
    extendWith("extensions/auto-off.mpe")
    execute {
        val library = resourceFile("lib/arm64-v8a/libapp.so")
        if (!library.isFile) throw PatchException("Include the original Sensibo ARM64 split.")
        val digest = stockDigest(library.readBytes())
        if (digest != stock && digest != half) throw PatchException("Use original Sensibo 3.8.24 (6029).")
        val so = resourceFile("lib/arm64-v8a/libmorphe_sensibo_auto_off.so", copy = false)
        so.parentFile?.mkdirs()
        input("libmorphe_sensibo_auto_off.so").use { src -> so.outputStream().use(src::copyTo) }
        val main = mutableClassDefBy("Lcom/sensibo/app/MainActivity;")
        val constructor = main.methods.single { it.name == "<init>" && it.parameterTypes.isEmpty() }
        val instructions = constructor.implementation!!.instructions
        check(instructions.last().opcode == Opcode.RETURN_VOID)
        constructor.addInstruction(instructions.size - 1,
            "invoke-static/range {p0 .. p0}, Lapp/sensibo/morphe/key/PhoneAutoOff;->attach(Landroid/app/Activity;)V")
        document("AndroidManifest.xml").use { doc ->
            fun tag(parent: org.w3c.dom.Node, type: String, label: String? = null): org.w3c.dom.Element {
                val node = doc.createElement(type)
                if (label != null) node.setAttributeNS(android, "android:name", label)
                parent.appendChild(node)
                return node
            }
            val app = doc.getElementsByTagName("application").item(0)
            val receiver = tag(app, "receiver", name)
            receiver.setAttributeNS(android, "android:exported", "false")
            val filter = tag(receiver, "intent-filter")
            for (action in listOf("android.intent.action.BOOT_COMPLETED", "android.intent.action.MY_PACKAGE_REPLACED",
                "android.intent.action.TIME_SET", "android.app.action.SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED")) {
                tag(filter, "action", action)
            }
        }
    }
    finalize {
        val lib = resourceFile("lib/arm64-v8a/libapp.so")
        val bytes = lib.readBytes()
        val elf = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN)
        val code = autoOffCode
        val end = cave + code.size
        check(end < 0xee0000 && bytes.sliceArray(cave until end).all { it == 0.toByte() })
        for ((address, expected, edit) in autoOffEdits) {
            check(elf.getInt(address) == expected) { "Unexpected Auto Off instruction at 0x${address.toString(16)}" }
            elf.putInt(address, edit)
        }
        code.copyInto(bytes, cave)
        for (offset in listOf(0xd0, 0xd8)) elf.putLong(offset, maxOf(elf.getLong(offset), (end - base).toLong()))
        elf.putLong(0x110, maxOf(elf.getLong(0x110), 0x90L))
        lib.writeBytes(bytes)
    }
}
