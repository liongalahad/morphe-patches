# Liongalahad TV Morphe Patches

One Morphe Manager source for NuvioTV and Stremio on Android TV.

| App | Supported official version | Patches |
| --- | --- | --- |
| NuvioTV | `1.1.1` (`com.nuvio.tv`, build 1081) | Local media, local downloads, local storage subtitles, mark SDH subtitles, side-by-side installation |
| Stremio Android TV | `1.10.4` (`com.stremio.one`) | Multi-account, addon reordering, side-by-side installation |

Open [Liongalahad TV Morphe Patches](https://morphe.software/add-source?github=liongalahad/morphe-patches) in Morphe Manager, or enter `github.com/liongalahad/morphe-patches` under **Sources → Add**. Enable **Pre-release patches** when adding the source. If you have already added it, enable the setting on its source card and tap **Update**. Manager lets you choose which apps to include. When you have also added the original app-specific sources, select this source when patching either app.

### Switching from an original source

The original NuvioTV and Stremio links now download the same combined bundle as this source. Update your original card to get both apps. If you added more than one of these links, keep one card enabled so Manager offers a single patch source. To switch to the new link, add it, use **Copy selection from another bundle** in Expert mode if you want your saved patch choices, then disable the original cards.

The app-specific repositories own the patch code, compatibility gates and issue history. Report app-specific problems in the [NuvioTV issues](https://github.com/liongalahad/liongalahad-nuviotv-morphe-patches/issues) or [Stremio issues](https://github.com/liongalahad/liongalahad-stremio-morphe-patches/issues).

## Build the combined bundle

Install Python 3.10 or later, JDK 21, and the Android SDK with platform 36. Set `JAVA_HOME` and `ANDROID_HOME`. Set `GITHUB_ACTOR` to your GitHub username and `GITHUB_TOKEN` to a token with `read:packages`. For builds with a populated Gradle cache, `MORPHE_GRADLE_PLUGIN_SRC` and `MORPHE_PATCHER_SRC` can point to compatible local checkouts.

```text
python build.py --version 1.0.0-beta.1 --work build/beta.1
```

`sources.json` pins the app-specific source commits. The build compiles one Android `.mpp` with the standard Morphe `buildAndroid` task, verifies both extension entries and Android DEX, and checks the patch counts, eligibility, defaults and options against the pinned inputs. The work directory receives `patches-list.json`, `patches-bundle.json` and the `.mpp` under `patches/build/libs/`. To build again, supply a fresh work directory.

Publish the `.mpp`, `patches-bundle.json`, `patches-list.json`, and SHA-256 checksums as GitHub release assets. Commit the generated JSON files to the root of `dev` so Manager can discover the prerelease. Copy the same metadata and checksums to the old source repositories' prerelease feeds and the NuvioTV default branch, keeping the download URL pointed at this repository. Confirm both old links and the new link load the same public bundle. Stable promotion requires physical Android TV acceptance for each app.
