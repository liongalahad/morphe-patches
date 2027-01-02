/* Link against Android's public libdl SONAME without a local Android sysroot.
 * The real libdl supplies this symbol on the device. This stub is never packaged.
 */
.global dl_iterate_phdr
.type dl_iterate_phdr, %function
dl_iterate_phdr:
    ret
