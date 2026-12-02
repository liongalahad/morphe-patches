import argparse
import json
import os
import re
import shutil
import subprocess
from datetime import datetime, timezone
from pathlib import Path
from urllib.request import urlretrieve
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parent
SOURCE_REPOSITORY = "liongalahad/morphe-patches"


def copy_tree(source, destination):
    if os.name == "nt":
        source = Path("\\\\?\\" + str(source.resolve()))
        destination = Path("\\\\?\\" + str(destination.resolve()))
    if not source.is_dir():
        raise FileNotFoundError(source)
    shutil.copytree(source, destination, dirs_exist_ok=True)


def input_tree(app, source, cache):
    repo = source["repository"]
    commit = source["commit"]
    archive = cache / app / commit
    if not archive.is_dir():
        archive.mkdir(parents=True)
        download = cache / f"{app}-{commit}.zip"
        if not download.is_file():
            urlretrieve(f"https://codeload.github.com/{repo}/zip/{commit}", download)
        with ZipFile(download) as source_zip:
            for entry in source_zip.infolist():
                _, _, relative = entry.filename.partition("/")
                if entry.is_dir() or not relative:
                    continue
                destination = archive / relative
                if not destination.resolve().is_relative_to(archive.resolve()):
                    raise ValueError(f"Unexpected archive member: {entry.filename}")
                if os.name == "nt":
                    destination = Path("\\\\?\\" + str(destination.resolve()))
                destination.parent.mkdir(parents=True, exist_ok=True)
                with source_zip.open(entry) as content, destination.open("wb") as output:
                    shutil.copyfileobj(content, output)
    return archive


def stage(work, nuvio, stremio, version):
    work.mkdir(parents=True)
    for filename in ("gradlew", "gradlew.bat", "settings.gradle.kts", "gradle.properties"):
        shutil.copy2(stremio / filename, work / filename)
    copy_tree(stremio / "gradle", work / "gradle")
    properties = work / "gradle.properties"
    properties.write_text(re.sub(r"(?m)^version\s*=.*$", f"version={version}", properties.read_text()))

    patches = work / "patches"
    copy_tree(stremio / "patches/src/main", patches / "src/main")
    copy_tree(nuvio / "patches/src/main/kotlin/io", patches / "src/main/kotlin/io")
    shutil.copy2(stremio / "patches/build.gradle.kts", patches / "build.gradle.kts")
    build = patches / "build.gradle.kts"
    content = build.read_text(encoding="utf-8")
    content = content.replace("Stremio Morphe Patches", "Liongalahad TV Morphe Patches")
    content = content.replace("Morphe patches for the official Stremio Android TV application",
                              "Morphe patches for NuvioTV and Stremio on Android TV")
    content = content.replace("liongalahad/liongalahad-stremio-morphe-patches", SOURCE_REPOSITORY)
    build.write_text(content, encoding="utf-8")

    for module in sorted((stremio / "patches").iterdir()):
        if (module / "patch.json").is_file():
            for folder in ("morphe/src/main", "src"):
                if (module / folder).is_dir():
                    copy_tree(module / folder, patches / module.name / folder)

    for name, source in (("nuviotv", nuvio), ("stremio", stremio)):
        extension = source / "extensions/extension"
        destination = work / "extensions" / name
        copy_tree(extension / "src/main", destination / "src/main")
        shutil.copy2(extension / "build.gradle.kts", destination / "build.gradle.kts")


def verify(work, version, sources):
    bundle = work / f"patches/build/libs/patches-{version}.mpp"
    with ZipFile(bundle) as archive:
        dex_files = [entry for entry in archive.infolist() if re.fullmatch(r"classes\d*\.dex", entry.filename)]
        if not dex_files or any(entry.file_size == 0 for entry in dex_files):
            raise ValueError("The bundle must contain non-empty Android DEX files")
        for app in sources:
            if archive.getinfo(f"extensions/{app}.mpe").file_size == 0:
                raise ValueError(f"Missing or empty extension: {app}")

    patch_list = work / "patches-list.json"
    patches = json.loads(patch_list.read_text(encoding="utf-8"))["patches"]
    for source in sources.values():
        package = source["package"]
        actual = sorted(patch["name"] for patch in patches if
                        [target["packageName"] for target in patch["compatiblePackages"]] == [package])
        expected = sorted(patch["name"] for patch in source["patch_list"])
        if len(actual) != source["patches"] or actual != expected:
            raise ValueError(f"Unexpected patches for {package}: {actual}")
    if len(patches) != sum(source["patches"] for source in sources.values()):
        raise ValueError("The bundle contains unexpected patches")

    for patch in patches:
        package = patch["compatiblePackages"][0]["packageName"]
        source = next(source for source in sources.values() if source["package"] == package)
        original = next(item for item in source["patch_list"] if item["name"] == patch["name"])
        if any(patch[key] != original[key] for key in ("compatiblePackages", "default", "options")):
            raise ValueError(f"Compatibility, defaults or options changed for {package} / {patch['name']}")

    metadata = {
        "created_at": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%S"),
        "description": "Five patches for NuvioTV 1.1.1 and three for Stremio Android TV 1.10.4.",
        "download_url": f"https://github.com/{SOURCE_REPOSITORY}/releases/download/v{version}/{bundle.name}",
        "signature_download_url": "",
        "version": version,
    }
    (work / "patches-bundle.json").write_text(json.dumps(metadata, indent=2) + "\n", encoding="utf-8")
    print(bundle.resolve())


def main():
    parser = argparse.ArgumentParser(description="Build a single Android Morphe source for NuvioTV and Stremio")
    parser.add_argument("--version", required=True)
    parser.add_argument("--cache", type=Path, default=ROOT / "inputs")
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--stage-only", action="store_true")
    parser.add_argument("--verify-only", action="store_true")
    args = parser.parse_args()
    if not re.fullmatch(r"\d+\.\d+\.\d+-beta\.\d+", args.version):
        parser.error("Expected a prerelease version such as 1.0.0-beta.1")

    sources = json.loads((ROOT / "sources.json").read_text(encoding="utf-8"))
    trees = {app: input_tree(app, source, args.cache) for app, source in sources.items()}
    for app, source in sources.items():
        source["patch_list"] = json.loads((trees[app] / "patches-list.json").read_text(encoding="utf-8"))["patches"]

    if not args.verify_only:
        stage(args.work, trees["nuviotv"], trees["stremio"], args.version)
        if args.stage_only:
            return
        wrapper = ["cmd", "/c", "gradlew.bat"] if os.name == "nt" else ["sh", "./gradlew"]
        subprocess.run([*wrapper, ":patches:generatePatchesList"], cwd=args.work, check=True)
    verify(args.work, args.version, sources)


if __name__ == "__main__":
    main()
