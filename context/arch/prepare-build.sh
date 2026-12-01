#!/bin/bash
set -ouex pipefail

cp /ctx/retry /usr/bin/retry

# A fixed mirror list. The ranked list from archlinux.org once put a slow
# mirror first, and pacman gave up on it ("Operation too slow"). The first
# two are Arch's own CDN and geo mirror, the others independent US operators.
cat >/etc/pacman.d/mirrorlist <<'MIRRORS'
Server = https://fastly.mirror.pkgbuild.com/$repo/os/$arch
Server = https://geo.mirror.pkgbuild.com/$repo/os/$arch
Server = https://arch.mirror.constant.com/$repo/os/$arch
Server = https://mirrors.rit.edu/archlinux/$repo/os/$arch
MIRRORS

retry pacman -Syyu --noconfirm
