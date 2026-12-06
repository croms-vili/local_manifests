# Lunaris-AOSP (`16.2`) - Xiaomi 11T Pro (`vili`)

Local manifest, helper scripts, and build guide for **Lunaris-AOSP (`16.2`)** on Xiaomi 11T Pro (`vili`) powered by Qualcomm Snapdragon 888 (`sm8350`).

* **Manifest:** [https://github.com/Lunaris-AOSP/android](https://github.com/Lunaris-AOSP/android) (Branch: `16.2`)
* **Target Repositories:** [croms-vili](https://github.com/croms-vili) (Branch: `lunaris-16` / `16` / `lineage-23.2`)

> **Notes**
> - `android_device_xiaomi_vili` and `android_device_xiaomi_sm8350-common` are on branch `lunaris-16`.
> - `android_kernel_xiaomi_sm8350` is on branch `lineage-24.0` (with BakaSU manual hooks).
> - `0mar99/private_keys` from the upstream manifest is omitted.

---

## Supported Devices

| Device | Codename | SoC | Product Makefile | Lunch Target |
|---|---|---|---|---|
| **Xiaomi 11T Pro** | `vili` | Snapdragon 888 (`sm8350`) | `device/xiaomi/vili/lineage_vili.mk` | `lineage_vili-bp4a-user` |

---

## Quick Setup & Build Instructions

### 1. Initialize Lunaris-AOSP Source Tree
In your working build directory, initialize the Lunaris-AOSP manifest on branch `16.2`:
```bash
repo init -u https://github.com/Lunaris-AOSP/android -b 16.2 --git-lfs
```

### 2. Add Local Manifest
Clone this repository directly into `.repo/local_manifests/`:
```bash
git clone https://github.com/croms-vili/local_manifests.git -b lunaris-16 .repo/local_manifests
```
*(Alternatively, download `local_manifest.xml` into `.repo/local_manifests/local_manifest.xml`:)*
```bash
mkdir -p .repo/local_manifests
curl -fsSL https://raw.githubusercontent.com/croms-vili/local_manifests/lunaris-16/local_manifest.xml -o .repo/local_manifests/local_manifest.xml
```

### 3. Sync Source Code
```bash
repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags --current-branch
```

### 4. Build Lunaris-AOSP
Set up the build environment and start the build:
```bash
# Setup build environment
. b*/env*

# Choose device target
lunch lineage_vili-bp4a-user

# Build Lunaris-AOSP
m bacon -j$(nproc --all)
```

---

## Alternative: Standalone Clone Script

If syncing or cloning trees manually outside `repo`:

```bash
# Default shallow clone on branch lunaris-16
curl -sL https://raw.githubusercontent.com/croms-vili/local_manifests/lunaris-16/clone_all.sh | bash

# Full history clone for all repositories
curl -sL https://raw.githubusercontent.com/croms-vili/local_manifests/lunaris-16/clone_all.sh | bash -s -- --full

# Sync / update all repositories
curl -sL https://raw.githubusercontent.com/croms-vili/local_manifests/lunaris-16/update_all.sh | bash
```
