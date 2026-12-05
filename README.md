# vili_trees (`croms-vili`)

Local manifest, helper scripts, and manual clone commands for Xiaomi 11T Pro (`vili`) trees hosted under [`croms-vili`](https://github.com/croms-vili).

> **Notes**
> - `android_kernel_xiaomi_sm8350` is left on `lineage-24.0` (already forked).
> - `0mar99/private_keys` from the upstream manifest is private/not found and is omitted.

## Scripts

```bash
chmod +x clone_all.sh update_all.sh
./clone_all.sh   # Clone all repositories
./update_all.sh  # Fetch and fast-forward pull all repositories
```

## Manual Clone Commands

```bash
# Device trees
git clone -b seventeen https://github.com/croms-vili/android_device_xiaomi_vili.git device/xiaomi/vili
git clone -b seventeen https://github.com/croms-vili/android_device_xiaomi_sm8350-common.git device/xiaomi/sm8350-common

# Vendor trees
git clone -b seventeen https://github.com/croms-vili/proprietary_vendor_xiaomi_vili.git vendor/xiaomi/vili
git clone -b seventeen https://github.com/croms-vili/proprietary_vendor_xiaomi_sm8350-common.git vendor/xiaomi/sm8350-common
git clone -b seventeen https://github.com/croms-vili/proprietary_vendor_xiaomi_camera.git vendor/xiaomi/camera
git clone -b seventeen https://github.com/croms-vili/vendor-xiaomi-vili-firmware.git vendor/xiaomi/vili-firmware

# Kernel (already forked)
git clone -b lineage-24.0 https://github.com/croms-vili/android_kernel_xiaomi_sm8350.git kernel/xiaomi/sm8350

# Hardware sources
git clone -b seventeen https://github.com/croms-vili/android_hardware_xiaomi.git hardware/xiaomi

# Extras
git clone -b seventeen https://github.com/croms-vili/proprietary_vendor_sony_dolby.git vendor/sony/dolby
git clone -b seventeen https://github.com/croms-vili/android_packages_apps_LunarisDolby.git packages/apps/LunarisDolby
git clone -b seventeen https://github.com/croms-vili/packages_apps_GameBar.git packages/apps/GameBar
git clone -b seventeen https://github.com/croms-vili/packages_apps_TouchServices.git packages/apps/TouchServices
git clone -b seventeen https://github.com/croms-vili/packages_apps_Matlog.git packages/apps/Matlog
git clone -b seventeen https://github.com/croms-vili/vendor_bcr.git vendor/bcr
```
