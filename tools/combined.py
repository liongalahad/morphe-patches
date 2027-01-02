"""Compile the two source trees against one Morphe runtime and produce one MPP."""
from pathlib import Path
import os
import subprocess
from zipfile import ZIP_DEFLATED, ZipFile

ROOT = Path(__file__).resolve().parents[1]
KOTLINC = "org.jetbrains.kotlin.cli.jvm.K2JVMCompiler"


def environment_path(name):
    value = os.environ.get(name)
    if not value:
        raise ValueError(f"Set {name} for the combined build. See README.md.")
    return Path(value).resolve(strict=True)


def classpath(*paths):
    return os.pathsep.join(map(str, paths))


def run(*args, cwd=None):
    subprocess.run(list(map(str, args)), cwd=cwd, check=True)


def compile_nuvio_extension(scratch, android, dex, compiler, version):
    nuvio = ROOT / "nuviotv/extensions/extension/src/main"
    classes = scratch / "nuvio-extension"
    classes.mkdir()
    extension_dependencies = []
    for name in ("MEDIA3_COMMON_AAR", "MEDIA3_DATASOURCE_AAR", "ANNOTATION_EXPERIMENTAL_AAR"):
        path = environment_path(name)
        with ZipFile(path) as aar:
            module_jar = scratch / f"{path.stem}.jar"
            module_jar.write_bytes(aar.read("classes.jar"))
            extension_dependencies.append(module_jar)
    config = scratch / "BuildConfig.java"
    config.write_text(
        "package io.github.liongalahad.nuviotv.extension;\n"
        "public final class BuildConfig {\n"
        f'    public static final String MORPHE_PATCH_VERSION = "{version}";\n'
        "}\n",
        encoding="utf-8",
    )
    sources = sorted(nuvio.rglob("*.java")) + [config]
    stdlib = next(compiler.glob("kotlin-stdlib-*.jar"))
    compile_path = classpath(android, *extension_dependencies, stdlib)
    run("java", "-cp", compiler / "*", KOTLINC, "-no-stdlib", "-no-reflect", "-jvm-target", "11",
        "-classpath", compile_path, "-d", classes, *sorted(nuvio.rglob("*.kt")), *sources)
    run("javac", "--release", "11", "-cp", classpath(compile_path, classes), "-d", classes, *sources)
    extension = scratch / "nuvio-extension.jar"
    run("jar", "cf", extension, "-C", classes, ".")
    output = scratch / "nuvio-extension-dex"
    output.mkdir()
    d8_classpath = [arg for path in (*extension_dependencies, stdlib) for arg in ("--classpath", path)]
    run("java", "-cp", dex, "com.android.tools.r8.D8", "--min-api", "28", "--output", output,
        "--lib", android, *d8_classpath, extension)
    return output / "classes.dex"


def build(work, version):
    desktop = environment_path("MORPHE_DESKTOP_JAR")
    android = environment_path("ANDROID_PLATFORM_JAR")
    dex = environment_path("D8_JAR")
    compiler = environment_path("KOTLIN_COMPILER_DIR")
    gson = environment_path("GSON_JAR")
    smali = os.environ.get("SMALI_CLASSPATH")
    if not smali:
        raise ValueError("Set SMALI_CLASSPATH for the combined build. See README.md.")

    work = work.resolve()
    work.mkdir(parents=True)
    scratch = work / "intermediates"
    scratch.mkdir()
    output = work / "patches/build/libs"
    output.mkdir(parents=True)
    sensibo = scratch / "sensibo.mpp"
    run("bash", ROOT / "sensibo/manager/build.sh", desktop, android, dex, compiler, smali, sensibo)
    nuvio_extension = compile_nuvio_extension(scratch, android, dex, compiler, version)

    nuvio = ROOT / "nuviotv/patches/src/main"
    generator = scratch / "PatchListGenerator.kt"
    generator.write_text(
        (nuvio / "kotlin/util/PatchListGenerator.kt").read_text(encoding="utf-8").replace("Patch<*>", "Patch"),
        encoding="utf-8",
    )
    classes = scratch / "patch-classes"
    compile_path = classpath(desktop, gson)
    run("java", "-cp", compiler / "*", KOTLINC, "-no-stdlib", "-no-reflect", "-jvm-target", "11",
        "-classpath", compile_path, "-d", classes, *sorted((nuvio / "kotlin/io").rglob("*.kt")), generator)

    # Recompile one DEX from both JVM patch class sets for Android Manager.
    with ZipFile(sensibo) as source:
        for entry in source.namelist():
            if entry.endswith(".class"):
                destination = classes / entry
                destination.parent.mkdir(parents=True, exist_ok=True)
                if destination.exists():
                    raise ValueError(f"Duplicate patch class: {entry}")
                destination.write_bytes(source.read(entry))
    patch_jar = scratch / "patch-classes.jar"
    run("jar", "cf", patch_jar, "-C", classes, "io", "-C", classes, "app")
    patch_dex = scratch / "patch-dex"
    patch_dex.mkdir()
    run("java", "-cp", dex, "com.android.tools.r8.D8", "--min-api", "26",
        "--classpath", desktop, "--lib", android, "--output", patch_dex, patch_jar)

    bundle = output / f"patches-{version}.mpp"
    with ZipFile(bundle, "w", ZIP_DEFLATED) as archive, ZipFile(sensibo) as source:
        archive.writestr("META-INF/MANIFEST.MF", (
            "Manifest-Version: 1.0\r\n"
            "Name: Liongalahad Morphe Patches\r\n"
            f"Version: {version}\r\n"
            "Patcher-Version: 2.9.0\r\n"
            "Source: https://github.com/liongalahad/morphe-patches\r\n\r\n"
        ))
        for namespace in ("io", "app"):
            for path in sorted((classes / namespace).rglob("*.class")):
                archive.write(path, path.relative_to(classes).as_posix())
        for path in sorted(patch_dex.glob("classes*.dex")):
            archive.write(path, path.name)
        for entry in source.namelist():
            if entry.startswith("extensions/") and not entry.endswith("/"):
                archive.writestr(entry, source.read(entry))
        archive.write(nuvio_extension, "extensions/nuviotv.mpe")
        props = (nuvio / "resources/morphe-build.properties").read_text(encoding="utf-8")
        archive.writestr("morphe-build.properties", props.replace("${version}", version))
    run("java", "-cp", classpath(classes, compile_path), "util.PatchListGeneratorKt", version, cwd=work / "patches")
