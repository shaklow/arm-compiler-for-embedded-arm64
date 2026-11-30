#!/usr/bin/env bash
set -euo pipefail

if [[ $(uname -s) != Linux || $(uname -m) != aarch64 ]] || ! command -v pacman >/dev/null; then
  printf '请在 Arch Linux ARM（aarch64）上运行此脚本。\n' >&2
  exit 1
fi

if (( EUID == 0 )); then
  printf '请用普通用户运行此脚本，安装软件包时会调用 sudo。\n' >&2
  exit 1
fi

if ! command -v sudo >/dev/null; then
  printf '请先安装 sudo，并确保当前用户可以使用它安装软件包。\n' >&2
  exit 1
fi

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
if [[ -f "$repo_dir/PKGBUILD" && -f "$repo_dir/arm-compiler-for-embedded.install" ]]; then
  sudo pacman -S --needed base-devel
else
  sudo pacman -S --needed base-devel git
  checkout_dir=$(mktemp -d ./.arm-compiler-for-embedded.XXXXXXXX)
  trap 'rm -rf -- "$checkout_dir"' EXIT
  git clone --depth 1 https://github.com/shaklow/arm-compiler-for-embedded-arm64.git "$checkout_dir"
  repo_dir=$checkout_dir
fi

(cd -- "$repo_dir" && makepkg --syncdeps --install --clean --cleanbuild --needed)
