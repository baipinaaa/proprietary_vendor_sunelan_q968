# Proprietary Vendor Blobs for Sunelan Q968 (Unisoc UMS9620)

TheMuppets-style proprietary vendor repository for **Sunelan Q968** (`q968`, Unisoc UMS9620 Android 13 base), derived from the trimmed stock Android 13 dump.

## Contents
- `proprietary/vendor/` & `proprietary/odm/` — Unpacked stock vendor & ODM files (privacy-sensitive preinstalled apps already removed from the base dump; zero files > 100 MB).
  - Q968 LineageOS 20 adaptations are already applied to `proprietary/vendor/`: `etc/fstab.YQ5` AVB flags stripped, `build.prop` display SR/enhance/HDR flags disabled, `etc/init/charge.rc` charging handed to LineageOS `charger`, `etc/init/hw/init.YQ5.rc` torch chown added, and the absent face HAL files removed (fingerprint HAL files kept).
- `metadata/{vendor,odm}_meta.txt` — Exact UID/GID/mode/SELinux labels (`path|uid|gid|octal_mode|selinux_ctx`) needed to build lossless `vendor.img` and `odm.img` with `build_prebuilt_images.py`.
- `ims/` — Minimal Unisoc AIDL VoLTE/VoNR IMS bridge from Q968 `system_ext`: `ims.apk` (`com.spreadtrum.ims`), `ims_bridged` daemon, `ims_bridged.rc`, `com.spreadtrum.ims.xml` privileged permission allowlist, and the six shared libraries (`libimsbrd.so`, `libn3am_jni.so`, `libavatar_lite.so`, `libAVRTTManager.so`, `libmme_jrtc.so`, `libvideo_call_engine_jni.so`).

## Building prebuilt images
Run from the root of an AOSP/LineageOS source tree (the repo is expected at `vendor/sunelan/q968`):

```bash
# Requires mkfs.erofs (erofs-utils) in PATH
python3 vendor/sunelan/q968/build_prebuilt_images.py
# or only one partition
python3 vendor/sunelan/q968/build_prebuilt_images.py --only vendor
```

Outputs `prebuilt/vendor.img` and `prebuilt/odm.img` (gitignored, never committed). `build_prebuilt_images.py` packs `proprietary/` with the SELinux contexts from `metadata/` via a deterministic PAX tar stream; it appends an AVB hash footer automatically when `external/avb/avbtool.py` is present.

## Building the LineageOS 20 ROM zip in CI

`.github/workflows/build-rom.yml` builds the complete LineageOS 20 (`lineage-20.0`)
ROM on GitHub Actions using `.repo-local-manifests/q968.xml`. The manifest pins
the device tree and this vendor repository at `lineage-20` and the kernel tree
at `main`. The workflow is triggered manually (`workflow_dispatch`) or by
changes to the workflow/manifest on `lineage-20`; set `mode: sync` to only
fetch source, or `mode: build` to sync, generate `prebuilt/vendor.img` and
`prebuilt/odm.img`, run `lunch lineage_q968-<variant>` + `mka bacon`, and upload
only the resulting `lineage-*.zip` (plus a SHA256SUMS and build logs). It does
not upload separate boot/recovery/vendor_boot images.

To reproduce locally in a full LineageOS 20 source tree:

```bash
repo init --depth=1 -u https://github.com/LineageOS/android.git -b lineage-20.0 --git-lfs
mkdir -p .repo/local_manifests
cp .repo-local-manifests/q968.xml .repo/local_manifests/q968.xml
repo sync -c --no-clone-bundle --no-tags --optimized-fetch --prune --force-sync -j$(nproc)
python3 vendor/sunelan/q968/build_prebuilt_images.py
source build/envsetup.sh
lunch lineage_q968-userdebug
mka bacon -j$(nproc)
```

A cold GitHub-hosted build may exceed the 6-hour job limit or runner disk;
re-run to benefit from the persisted ccache, or use a self-hosted/large cloud
runner (see the star2lte-los22 CI notes).

## Companion repositories
- Device tree: https://github.com/baipinaaa/android_device_sunelan_q968 (`lineage-20`)
- Kernel tree: https://github.com/baipinaaa/android_kernel_sunelan_q968 (`main`)
