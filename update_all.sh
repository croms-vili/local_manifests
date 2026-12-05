#!/usr/bin/env bash
set -euo pipefail

if [[ -n "${BASH_SOURCE[0]:-}" ]]; then
  ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
else
  ROOT_DIR="$PWD"
fi

# Format: "local_path|branch"
REPOS=(
  "device/xiaomi/vili|seventeen"
  "device/xiaomi/sm8350-common|seventeen"
  "vendor/xiaomi/vili|seventeen"
  "vendor/themes|seventeen"
  "vendor/xiaomi/sm8350-common|seventeen"
  "vendor/xiaomi/camera|seventeen"
  "vendor/xiaomi/vili-firmware|seventeen"
  "kernel/xiaomi/sm8350|lineage-24.0"
  "hardware/xiaomi|seventeen"
  "frameworks/base|seventeen"
  "hardware/qcom-caf/common|seventeen"
  "vendor/sony/dolby|seventeen"
  "packages/apps/LunarisDolby|seventeen"
)

for entry in "${REPOS[@]}"; do
  IFS="|" read -r path branch <<< "$entry"
  target="$ROOT_DIR/$path"
  if [[ ! -d "$target/.git" ]]; then
    echo "[WARN] $path is not cloned yet, skipping"
    continue
  fi
  echo "[UPDATE] $path ($branch)"
  git -C "$target" fetch origin "$branch"
  git -C "$target" checkout "$branch"
  git -C "$target" pull --ff-only origin "$branch"
done

echo "Done updating all repositories."
