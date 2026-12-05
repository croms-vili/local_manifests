#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Format: "local_path|branch"
REPOS=(
  "device/xiaomi/vili|seventeen"
  "device/xiaomi/sm8350-common|seventeen"
  "vendor/xiaomi/vili|seventeen"
  "vendor/xiaomi/sm8350-common|seventeen"
  "vendor/xiaomi/camera|seventeen"
  "vendor/xiaomi/vili-firmware|seventeen"
  "kernel/xiaomi/sm8350|lineage-24.0"
  "hardware/xiaomi|seventeen"
  "vendor/sony/dolby|seventeen"
  "packages/apps/LunarisDolby|seventeen"
  "packages/apps/GameBar|seventeen"
  "packages/apps/TouchServices|seventeen"
  "packages/apps/Matlog|seventeen"
  "vendor/bcr|seventeen"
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
