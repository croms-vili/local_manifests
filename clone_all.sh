#!/usr/bin/env bash
set -euo pipefail

BASE_URL="https://github.com/croms-vili"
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

# Format: "repo_name|local_path|branch"
REPOS=(
  "android_device_xiaomi_vili|device/xiaomi/vili|seventeen"
  "android_device_xiaomi_sm8350-common|device/xiaomi/sm8350-common|seventeen"
  "proprietary_vendor_xiaomi_vili|vendor/xiaomi/vili|seventeen"
  "vendor_themes|vendor/themes|seventeen"
  "proprietary_vendor_xiaomi_sm8350-common|vendor/xiaomi/sm8350-common|seventeen"
  "proprietary_vendor_xiaomi_camera|vendor/xiaomi/camera|seventeen"
  "vendor-xiaomi-vili-firmware|vendor/xiaomi/vili-firmware|seventeen"
  "android_kernel_xiaomi_sm8350|kernel/xiaomi/sm8350|lineage-24.0"
  "android_hardware_xiaomi|hardware/xiaomi|seventeen"
  "frameworks_base|frameworks/base|seventeen"
  "hardware_qcom-caf_common|hardware/qcom-caf/common|seventeen"
  "proprietary_vendor_sony_dolby|vendor/sony/dolby|seventeen"
  "android_packages_apps_LunarisDolby|packages/apps/LunarisDolby|seventeen"
)

for entry in "${REPOS[@]}"; do
  IFS="|" read -r repo path branch <<< "$entry"
  target="$ROOT_DIR/$path"
  if [[ -d "$target/.git" ]]; then
    echo "[SKIP] $path already exists"
    continue
  fi
  mkdir -p "$(dirname "$target")"
  echo "[CLONE] $BASE_URL/$repo.git ($branch) -> $path"
  if [[ "$FULL_CLONE" == true ]]; then
    git clone -b "$branch" "$BASE_URL/$repo.git" "$target"
  else
    git clone --depth=1 -b "$branch" "$BASE_URL/$repo.git" "$target"
  fi
done

echo "Done cloning all repositories."
