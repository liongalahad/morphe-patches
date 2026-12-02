# Liongalahad TV Morphe Patches

One Morphe Manager source for NuvioTV and Stremio on Android TV.

| App | Supported official version | Patches |
| --- | --- | --- |
| NuvioTV | `1.1.1` (`com.nuvio.tv`, build 1081) | Local media, local downloads, local storage subtitles, mark SDH subtitles, side-by-side installation |
| Stremio Android TV | `1.13.1` and `1.10.4` (`com.stremio.one`) | Multi-account, addon reordering, Stremio side-by-side installation |

Open [Liongalahad TV Morphe Patches](https://morphe.software/add-source?github=liongalahad/morphe-patches) in Morphe Manager, or enter `github.com/liongalahad/morphe-patches` under **Sources → Add**. The combined beta is available through the new source's regular feed. Manager lets you choose which apps to include.

### Switching from an original source

The original NuvioTV and Stremio links download the same combined bundle. Update your original card to get both apps. The original Stremio card uses its existing **Pre-release patches** setting. Switch to the new link to use the regular feed, and use **Copy selection from another bundle** in Expert mode to carry over saved choices. If you added more than one of these links, keep one card enabled to see a single patch source.

The app-specific repositories own the patch code, compatibility gates and issue history. Report app-specific problems in the [NuvioTV issues](https://github.com/liongalahad/liongalahad-nuviotv-morphe-patches/issues) or [Stremio issues](https://github.com/liongalahad/liongalahad-stremio-morphe-patches/issues).

## Build the combined bundle

Install Python 3.10 or later, JDK 21, and the Android SDK with platform 36. Set `JAVA_HOME` and `ANDROID_HOME`. Set `GITHUB_ACTOR` to your GitHub username and `GITHUB_TOKEN` to a token with `read:packages`. For builds with a populated Gradle cache, `MORPHE_GRADLE_PLUGIN_SRC` and `MORPHE_PATCHER_SRC` can point to compatible local checkouts.

```text
python build.py --version 1.2.0 --work build/1.2.0
```

`sources.json` pins the app-specific source commits. The build compiles one Android `.mpp` with the standard Morphe `buildAndroid` task, verifies both extension entries and Android DEX, and checks the patch counts, eligibility, defaults and options against the pinned inputs. The work directory receives `patches-list.json`, `patches-bundle.json` and the `.mpp` under `patches/build/libs/`. To build again, supply a fresh work directory.

Publish the `.mpp`, `patches-bundle.json`, `patches-list.json`, and SHA-256 checksums as GitHub release assets. Use the Beta label in the release title and publish the beta metadata to this repository's `main` and `dev` feeds. Copy the same metadata and checksums to the old source repos' active feeds, keeping the download URL pointed at this repository. Confirm every active feed loads the same Android bundle. Removing the Beta label requires physical Android TV acceptance for each app.
