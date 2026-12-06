#!/usr/bin/env bash
set -euo pipefail

BASE_URL="https://github.com/croms-vili"
GITHUB_URL="https://github.com"
if [[ -n "${BASH_SOURCE[0]:-}" ]]; then
  ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
else
  ROOT_DIR="$PWD"
fi

FULL_CLONE=false
for arg in "$@"; do
  case "$arg" in
    --full) FULL_CLONE=true ;;
  esac
done

# Format: "repo_url_or_name|local_path|branch"
REPOS=(
  # Device Trees
  "$BASE_URL/android_device_xiaomi_vili.git|device/xiaomi/vili|lunaris-16"
  "$BASE_URL/android_device_xiaomi_sm8350-common.git|device/xiaomi/sm8350-common|lunaris-16"

  # Kernel
  "$BASE_URL/android_kernel_xiaomi_sm8350.git|kernel/xiaomi/sm8350|lineage-23.2"

  # Vendor Trees
  "$BASE_URL/proprietary_vendor_xiaomi_vili.git|vendor/xiaomi/vili|lineage-23.2"
  "$BASE_URL/proprietary_vendor_xiaomi_sm8350-common.git|vendor/xiaomi/sm8350-common|derp-16.2"
  "$BASE_URL/proprietary_vendor_xiaomi_camera.git|vendor/xiaomi/camera|lineage-23.2"
  "$BASE_URL/vendor-xiaomi-vili-firmware.git|vendor/xiaomi/vili-firmware|seventeen"

  # Hardware
  "$BASE_URL/android_hardware_xiaomi.git|hardware/xiaomi|lineage-23.2"

  # Extras
  "$BASE_URL/proprietary_vendor_sony_dolby.git|vendor/sony/dolby|16-Lunaris"
  "$BASE_URL/android_packages_apps_LunarisDolby.git|packages/apps/LunarisDolby|16"
  "$GITHUB_URL/kenway214/packages_apps_GameBar.git|packages/apps/GameBar|lineage-23.2"
  "$GITHUB_URL/AOSP-for-vili/packages_apps_TouchServices.git|packages/apps/TouchServices|lineage-23.2"
)

for entry in "${REPOS[@]}"; do
  IFS="|" read -r repo_url path branch <<< "$entry"
  target="$ROOT_DIR/$path"

  if [[ -d "$target/.git" ]]; then
    echo "[SKIP]   $path already exists"
    continue
  fi

  mkdir -p "$(dirname "$target")"
  echo "[CLONE]  $repo_url ($branch) -> $path"

  if [[ "$FULL_CLONE" == true ]]; then
    git clone -b "$branch" "$repo_url" "$target"
  else
    git clone --depth=1 -b "$branch" "$repo_url" "$target"
  fi
done

echo "Done cloning all repositories."
