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

## Companion repositories
- Device tree: https://github.com/baipinaaa/android_device_sunelan_q968 (`lineage-20`)
- Kernel tree: https://github.com/baipinaaa/android_kernel_sunelan_q968 (`lineage-20`)
