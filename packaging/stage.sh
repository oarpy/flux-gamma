#!/bin/sh
# Lay out an installed flux-gamma under $1 with the prefix /usr, from a release build.
# The release tarball and the Arch Linux package (packaging/arch/PKGBUILD) are made from this tree.
set -eu
dest=${1:?usage: stage.sh DEST}
cd "$(dirname "$0")/.."

install -Dm755 target/release/flux-gamma "$dest/usr/bin/flux-gamma"
install -Dm644 assets/org.flux.Gamma.service "$dest/usr/share/dbus-1/services/org.flux.Gamma.service"
install -Dm644 LICENSE "$dest/usr/share/licenses/flux-gamma/LICENSE"
