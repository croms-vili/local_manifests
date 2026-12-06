# YAAP (Yet Another AOSP Project) - Xiaomi 11T Pro (`vili`)

Local manifest, helper scripts, and build guide for **YAAP (`seventeen`)** on Xiaomi 11T Pro (`vili`) powered by Qualcomm Snapdragon 888 (`sm8350`).

* **Manifest:** [https://github.com/croms-vili/manifest](https://github.com/croms-vili/manifest) (Fork of [`yaap/manifest`](https://github.com/yaap/manifest), Branch: `seventeen`)
* **Target Repositories:** [croms-vili](https://github.com/croms-vili) (Branch: `seventeen`)

> **Notes**
> - `android_kernel_xiaomi_sm8350` is on branch `lineage-24.0`.
> - `hardware/qcom-caf/sm8350/audio` (`lineage-24.0-caf-sm8350`) and `vendor/qcom/opensource/audio-hal/st-hal` (`lineage-24.0`) are overridden from LineageOS.
> - `0mar99/private_keys` from the upstream manifest is omitted.

---

## Supported Devices

| Device | Codename | SoC | Product Makefile | Lunch Target |
|---|---|---|---|---|
| **Xiaomi 11T Pro** | `vili` | Snapdragon 888 (`sm8350`) | `device/xiaomi/vili/yaap_vili.mk` | `yaap_vili-userdebug` |

---

## Quick Setup & Build Instructions

### 1. Initialize YAAP Source Tree
In your working build directory, initialize the forked manifest on branch `seventeen`:
```bash
repo init -u https://github.com/croms-vili/manifest.git -b seventeen --git-lfs
```

### 2. Add Local Manifest
Clone this repository directly into `.repo/local_manifests/`:
```bash
git clone https://github.com/croms-vili/local_manifests.git -b seventeen .repo/local_manifests
```
*(Alternatively, download `local_manifest.xml` into `.repo/local_manifests/local_manifest.xml`:)*
```bash
mkdir -p .repo/local_manifests
curl -fsSL https://raw.githubusercontent.com/croms-vili/local_manifests/seventeen/local_manifest.xml -o .repo/local_manifests/local_manifest.xml
```

### 3. Sync Source Code
```bash
repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags --current-branch
```

### 4. Build YAAP
Set up the build environment and start the build:
```bash
# Setup build environment
source build/envsetup.sh

# Choose device target
lunch yaap_vili-userdebug

# Build YAAP
m yaap -j$(nproc --all)
```

---

## Alternative: Standalone Clone Script

If syncing or cloning trees manually outside `repo`:

```bash
# Default shallow clone on branch seventeen
curl -sL https://raw.githubusercontent.com/croms-vili/local_manifests/seventeen/clone_all.sh | bash

# Full history clone for all repositories
curl -sL https://raw.githubusercontent.com/croms-vili/local_manifests/seventeen/clone_all.sh | bash -s -- --full

# Sync / update all repositories
curl -sL https://raw.githubusercontent.com/croms-vili/local_manifests/seventeen/update_all.sh | bash
```

---

## Manual Clone Commands (`seventeen` Branch)

From the root of your YAAP source tree:

```bash
# Device Trees
git clone https://github.com/croms-vili/android_device_xiaomi_vili.git -b seventeen device/xiaomi/vili && \
git clone https://github.com/croms-vili/android_device_xiaomi_sm8350-common.git -b seventeen device/xiaomi/sm8350-common && \

# Vendor Trees
git clone https://github.com/croms-vili/vendor_themes.git -b seventeen vendor/themes && \
git clone https://github.com/croms-vili/proprietary_vendor_xiaomi_vili.git -b seventeen vendor/xiaomi/vili && \
git clone https://github.com/croms-vili/proprietary_vendor_xiaomi_sm8350-common.git -b seventeen vendor/xiaomi/sm8350-common && \
git clone https://github.com/croms-vili/proprietary_vendor_xiaomi_camera.git -b seventeen vendor/xiaomi/camera && \
git clone https://github.com/croms-vili/vendor-xiaomi-vili-firmware.git -b seventeen vendor/xiaomi/vili-firmware && \

# Kernel
git clone https://github.com/croms-vili/android_kernel_xiaomi_sm8350.git -b lineage-24.0 kernel/xiaomi/sm8350 && \

# Frameworks
git clone https://github.com/croms-vili/frameworks_base.git -b seventeen frameworks/base && \

# Hardware Sources
git clone https://github.com/croms-vili/android_hardware_xiaomi.git -b seventeen hardware/xiaomi && \
git clone https://github.com/croms-vili/hardware_qcom-caf_common.git -b seventeen hardware/qcom-caf/common && \

# Extras
git clone https://github.com/croms-vili/proprietary_vendor_sony_dolby.git -b seventeen vendor/sony/dolby && \
git clone https://github.com/croms-vili/android_packages_apps_LunarisDolby.git -b seventeen packages/apps/LunarisDolby
```

---

## Repositories Included

| # | Local Target Path | Repository | Branch |
|:---:|---|---|:---:|
| 1 | `device/xiaomi/vili` | [`android_device_xiaomi_vili`](https://github.com/croms-vili/android_device_xiaomi_vili) | `seventeen` |
| 2 | `device/xiaomi/sm8350-common` | [`android_device_xiaomi_sm8350-common`](https://github.com/croms-vili/android_device_xiaomi_sm8350-common) | `seventeen` |
| 3 | `vendor/themes` | [`vendor_themes`](https://github.com/croms-vili/vendor_themes) | `seventeen` |
| 4 | `vendor/xiaomi/vili` | [`proprietary_vendor_xiaomi_vili`](https://github.com/croms-vili/proprietary_vendor_xiaomi_vili) | `seventeen` |
| 5 | `vendor/xiaomi/sm8350-common` | [`proprietary_vendor_xiaomi_sm8350-common`](https://github.com/croms-vili/proprietary_vendor_xiaomi_sm8350-common) | `seventeen` |
| 6 | `vendor/xiaomi/camera` | [`proprietary_vendor_xiaomi_camera`](https://github.com/croms-vili/proprietary_vendor_xiaomi_camera) | `seventeen` |
| 7 | `vendor/xiaomi/vili-firmware` | [`vendor-xiaomi-vili-firmware`](https://github.com/croms-vili/vendor-xiaomi-vili-firmware) | `seventeen` |
| 8 | `kernel/xiaomi/sm8350` | [`android_kernel_xiaomi_sm8350`](https://github.com/croms-vili/android_kernel_xiaomi_sm8350) | `lineage-24.0` |
| 9 | `frameworks/base` | [`frameworks_base`](https://github.com/croms-vili/frameworks_base) | `seventeen` |
| 10 | `hardware/xiaomi` | [`android_hardware_xiaomi`](https://github.com/croms-vili/android_hardware_xiaomi) | `seventeen` |
| 11 | `hardware/qcom-caf/common` | [`hardware_qcom-caf_common`](https://github.com/croms-vili/hardware_qcom-caf_common) | `seventeen` |
| 12 | `vendor/sony/dolby` | [`proprietary_vendor_sony_dolby`](https://github.com/croms-vili/proprietary_vendor_sony_dolby) | `seventeen` |
| 13 | `packages/apps/LunarisDolby` | [`android_packages_apps_LunarisDolby`](https://github.com/croms-vili/android_packages_apps_LunarisDolby) | `seventeen` |
| 14 | `hardware/qcom-caf/sm8350/audio` | [`android_hardware_qcom_audio`](https://github.com/LineageOS/android_hardware_qcom_audio) | `lineage-24.0-caf-sm8350` |
| 15 | `vendor/qcom/opensource/audio-hal/st-hal` | [`android_vendor_qcom_opensource_audio-hal_st-hal`](https://github.com/LineageOS/android_vendor_qcom_opensource_audio-hal_st-hal) | `lineage-24.0` |
