package app.sensibo.morphe.schedule

import app.morphe.patcher.patch.PatchException
import java.nio.ByteBuffer
import java.nio.ByteOrder

// All sites belong to Sensibo 3.8.24 ARM64 (6029). The shared settings finalizer
// runs after the automation patches have validated the original library.
internal fun patchNativeApiKeys() {
    val library = sensiboLibrary()
    val bytes = library.readBytes()
    val elf = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN)
    val edits = listOf(
        // Mount the original native API Keys widget on Android.
        Triple(0x80e49c, 0x91409b60u, 0xf943e760u),
        Triple(0x80e4a0, 0xf9428c00u, 0xd503201fu),
        // Keep request/status diagnostics without attaching response-body text.
        Triple(0x632bbc, 0x940000afu, 0xf943e760u),
        // Use the stock Select label and check icon for the row's selection.
        Triple(0xcaef94, 0x9140f762u, 0x9140df62u),
        Triple(0xcaef98, 0xf9428842u, 0xf940a042u),
        Triple(0xcaf02c, 0x9140f760u, 0x9140c360u),
        Triple(0xcaf030, 0xf9428c00u, 0xf946f800u),
        Triple(0xcaf3e0, 0x97f32f4eu, 0x9408c008u),
    )
    val cave = 0xedf400
    val code = input("api-key-route.bin").use { it.readBytes() }
    val end = cave + code.size
    if (end >= 0xee0000 || (cave until end).any { bytes[it] != 0.toByte() }) {
        throw PatchException("Sensibo API key bridge storage is unavailable.")
    }
    for ((site, expected, _) in edits) {
        if (elf.getInt(site) != expected.toInt()) {
            throw PatchException("Unexpected Sensibo API key instruction at 0x${site.toString(16)}.")
        }
    }
    for ((site, _, replacement) in edits) elf.putInt(site, replacement.toInt())
    code.copyInto(bytes, cave)
    for (offset in listOf(0xd0, 0xd8)) elf.putLong(offset, maxOf(elf.getLong(offset), (end - 0x5a0000).toLong()))
    elf.putLong(0x110, maxOf(elf.getLong(0x110), 0x98))
    library.writeBytes(bytes)
}
