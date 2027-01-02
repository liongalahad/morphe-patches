# Liongalahad Morphe Patches

Morphe patches for NuvioTV on Android TV and Sensibo on Android.

## Supported patches

NuvioTV 1.1.1 (`com.nuvio.tv`, build 1081)

- Local Media
- Local Downloads
- Allow Importing Subs from Local Storage
- Mark SDH Subtitles
- Side-by-side installation

Sensibo 3.8.24 (`com.sensibo.app`, build 6029, ARM64, Android 12L or later)

- 0.5°C Climate React slider
- Local Climate React power sync, schedules and geofence actions
- Phone Auto Off

See the [Sensibo guide](sensibo/) for setup and background permissions.

## Installation

Open [Liongalahad Morphe Patches](https://morphe.software/add-source?github=liongalahad/morphe-patches) in Morphe Manager, or enter `github.com/liongalahad/morphe-patches` under **Sources → Add**. The shared source receives the combined bundle when it is released. At that release, previously saved NuvioTV and Stremio source links will point to the legacy NuvioTV-only bundle.

## Stremio support discontinued

Stremio now offers native profiles and add-on reordering. The Stremio patches have been retired. Previous releases and source history remain available.

## Build the combined bundle

Use Linux, Python 3.10 or later, JDK 21, Clang, and AArch64 GNU binutils. On an x86-64 host, install an AArch64 GNU cross-toolchain with headers. Set these paths to your local build tools.

| Variable | Build input |
| --- | --- |
| `MORPHE_DESKTOP_JAR` | Morphe Desktop 2.9.0 all-in-one JAR |
| `ANDROID_PLATFORM_JAR` | Android SDK platform 37 `android.jar` |
| `D8_JAR` | Android SDK build-tools 37 `lib/d8.jar` |
| `KOTLIN_COMPILER_DIR` | Kotlin 2.4.21 compiler embeddable, stdlib, and compiler runtime dependency JARs |
| `GSON_JAR` | Gson 2.13.2 |
| `SMALI_CLASSPATH` | Smali 3.0.9 and runtime dependencies, e.g. a Java classpath ending in `/*` |
| `MEDIA3_COMMON_AAR` | AndroidX Media3 Common 1.8.0 AAR |
| `MEDIA3_DATASOURCE_AAR` | AndroidX Media3 DataSource 1.8.0 AAR |
| `ANNOTATION_EXPERIMENTAL_AAR` | AndroidX Annotation Experimental 1.4.1 AAR |

```sh
python build.py --version 1.3.0-beta.1 --work build/1.3.0-beta.1
```

Use a fresh work directory. Use `--verify-only` to recheck an existing output. The build compiles both source trees into one Android and desktop Morphe `.mpp` under `patches/build/libs/` and generates `patches-list.json` and `patches-bundle.json` in the work directory. It verifies the extension DEX files, application compatibility, patch counts, defaults and options against the app catalogues. Building the bundle needs no Sensibo APK, account credentials or signing key. Testing application to Sensibo requires an original ARM64 package. The [Sensibo guide](sensibo/) links to the exact XAPK.

## Legacy feeds and releases

Use `python build.py --nuvio-only --version VERSION --work build/legacy` for the legacy NuvioTV-only artifact, `patches-VERSION-nuviotv.mpp`. This retains the original Gradle build. Use `--stage-only` to prepare the legacy Gradle work tree without compiling it. The legacy build requires the Android SDK platform 36, `ANDROID_HOME`, and the existing Morphe Maven package access or configured local Gradle plugin and patcher checkouts.

Publish the combined `.mpp`, metadata and checksums to the shared repository. Point the legacy NuvioTV and Stremio feeds to the NuvioTV-only release asset. Match the catalogue and checksums to each feed's actual bundle. Verify the public combined release asset in Morphe Manager before marking the release verified. A stable NuvioTV release also requires physical Android TV acceptance.

## Development

Work on `dev` and report problems in the [issue tracker](https://github.com/liongalahad/morphe-patches/issues). Application code and validation instructions live in [NuvioTV](nuviotv/) and [Sensibo](sensibo/).
