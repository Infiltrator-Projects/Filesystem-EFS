#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
set -eu
version=$(cat VERSION)
out=$(realpath -m "${1:-dist}")
mkdir -p "$out"
stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
make all
install -Dm755 build/EFS.so "$stage/System/Libraries/Filesystems/EFS.so"
install -Dm644 preview/Filesystem-EFS.pdf "$stage/System/Resources/Manuals/Filesystems/EFS.pdf"
mkdir -p "$stage/DEBIAN"
cat > "$stage/DEBIAN/control" <<EOF
Package: filesystem-efs
Version: $version
Architecture: amd64
Maintainer: Infiltrator Projects
Description: Native SGI Extent File System Common V2 module
EOF
dpkg-deb --build --root-owner-group "$stage" "$out/filesystem-efs_${version}_amd64.deb"
