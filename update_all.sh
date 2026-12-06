#!/usr/bin/env bash
set -euo pipefail

if [[ -n "${BASH_SOURCE[0]:-}" ]]; then
  ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
else
  ROOT_DIR="$PWD"
fi

# Format: "local_path|branch"
REPOS=(
  # Device Trees
  "device/xiaomi/vili|lunaris-16"
  "device/xiaomi/sm8350-common|lunaris-16"

  # Kernel
  "kernel/xiaomi/sm8350|lineage-24.0"

  # Vendor Trees
  "vendor/xiaomi/vili|lineage-23.2"
  "vendor/xiaomi/sm8350-common|derp-16.2"
  "vendor/xiaomi/camera|lineage-23.2"
  "vendor/xiaomi/vili-firmware|seventeen"

  # Hardware
  "hardware/xiaomi|lineage-23.2"

  # Extras
  "vendor/sony/dolby|16-Lunaris"
  "packages/apps/LunarisDolby|16"
  "packages/apps/GameBar|lineage-23.2"
  "packages/apps/TouchServices|lineage-23.2"
)

for entry in "${REPOS[@]}"; do
  IFS="|" read -r path branch <<< "$entry"
  target="$ROOT_DIR/$path"

  if [[ ! -d "$target/.git" ]]; then
    echo "[WARN]   $path is not cloned yet, skipping"
    continue
  fi

  echo "[UPDATE] $path ($branch)"
  git -C "$target" fetch origin "$branch"
  git -C "$target" checkout -B "$branch" FETCH_HEAD
  if [[ -f "$target/.gitmodules" ]]; then
    git -C "$target" submodule update --init --recursive
  fi
done

echo "Done updating all repositories."
