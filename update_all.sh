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
  "device/xiaomi/vili|seventeen"
  "device/xiaomi/sm8350-common|seventeen"

  # Kernel
  "kernel/xiaomi/sm8350|lineage-24.0"

  # Vendor Trees
  "vendor/xiaomi/vili|seventeen"
  "vendor/xiaomi/sm8350-common|seventeen"
  "vendor/xiaomi/camera|seventeen"
  "vendor/xiaomi/vili-firmware|seventeen"

  # Hardware
  "hardware/xiaomi|seventeen"

  # Extras (Dolby)
  "vendor/sony/dolby|seventeen"
  "packages/apps/LunarisDolby|seventeen"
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
