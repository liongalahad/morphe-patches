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
        // Native route animation has reached AnimationStatus.completed.
        Triple(0xb549b0, 0xaa0003e2u, 0x140e2ba8u),
        // Claim a managed picker exit before the underlying Flutter page can appear.
        Triple(0x608a38, 0xaa0003e1u, 0x14235b66u),
        // Observe key picker navigation without changing unrelated routes.
        Triple(0x60bde0, 0xb8053020u, 0x14234e3cu),
        Triple(0xa98ff0, 0xaa1603e0u, 0x141119d8u),
        Triple(0xb23a20, 0xb800f056u, 0x140eef50u),
        // Mount the original native API Keys widget on Android.
        Triple(0x80e49c, 0x91409b60u, 0xf943e760u),
        Triple(0x80e4a0, 0xf9428c00u, 0xd503201fu),
        // Keep request/status diagnostics without attaching response-body text.
        Triple(0x632bbc, 0x940000afu, 0xf943e760u),
        // Use the two original spacing allocations for the reveal context and callback.
        Triple(0xcaed1c, 0xd2800201u, 0xd2800021u),
        Triple(0xcaed20, 0x97e8d74eu, 0x940894e6u),
        Triple(0xcaed24, 0xa9460740u, 0x1408c1ebu),
        Triple(0xcaed5c, 0x97e8d58du, 0x940895cfu),
        // Root intermediate row parts in a private array, then discard it after layout.
        Triple(0xcaee2c, 0xf96b0b61u, 0x1408c1e1u),
        // Render six bullets. The real key never enters the Flutter Text widget.
        Triple(0xcaeeb4, 0xb840b109u, 0x9140b369u),
        Triple(0xcaeeb8, 0x8b1c8129u, 0xf941c129u),
        Triple(0xcaeec8, 0x1e661000u, 0x1408c18eu),
        Triple(0xcaeecc, 0x97e6600au, 0x97ee7234u),
        Triple(0xcaeed0, 0xfc1b83a0u, 0x1408c190u),
        // Build a dedicated stock visibility icon and button for this row.
        Triple(0xcaef48, 0x97e8d6c4u, 0x97e59428u),
        Triple(0xcaef4c, 0xa9460740u, 0x1408c175u),
        Triple(0xcaef84, 0x97e8d503u, 0x97efc4bfu),
        Triple(0xcaef88, 0xf81e83a0u, 0x1408c16eu),
        // Keep mask, Show, Select and Delete on a separate width-bounded line.
        Triple(0xcaf098, 0xd28000c2u, 0xd2800102u),
        Triple(0xcaf0b0, 0xf85e83a0u, 0x1408c0f4u),
        Triple(0xcaf0d8, 0xd28000c0u, 0xd2800100u),
        Triple(0xcaf0f4, 0x91408764u, 0x9140a764u),
        Triple(0xcaf0f8, 0xf9475484u, 0xf9444484u),
        // Place the original key name above the actions and allow it to wrap.
        Triple(0xcaf14c, 0xf85d83a0u, 0x1408c0d9u),
        Triple(0xcaf180, 0x97e59180u, 0x97e59186u),
        Triple(0xcaf188, 0xf964bf60u, 0xf964bb60u),
        Triple(0xcaf194, 0x9140a760u, 0x91408760u),
        Triple(0xcaf198, 0xf9444400u, 0xf9475400u),
        Triple(0xcaf1ac, 0x91408763u, 0x91408f63u),
        Triple(0xcaf1b0, 0xf9475c63u, 0xf9463863u),
        // Distinguish an explicit reveal from selection using the tapped closure.
        Triple(0xcaf3dc, 0xb8007020u, 0x1408c06du),
        // Use the stock Select label and check icon for the row's selection.
        Triple(0xcaef94, 0x9140f762u, 0x9140df62u),
        Triple(0xcaef98, 0xf9428842u, 0xf940a042u),
        // Resolve the row icon and accessibility label from the stored key.
        Triple(0xcaf02c, 0x9140f760u, 0x1408c175u),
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
