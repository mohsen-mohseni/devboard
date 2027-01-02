#!/bin/sh
# Builds dist/devboard_<version>_amd64.deb. Needs blood, clang and dpkg-deb.
set -eu
umask 022
cd "$(dirname "$0")/.."
version=$(sed -n 's/^ *version: "\(.*\)".*/\1/p' package.blood)
[ -n "$version" ] || { echo "no version in package.blood" >&2; exit 1; }
root=$(mktemp -d)
trap 'rm -rf "$root"' EXIT
chmod 755 "$root"

# "generic" also runs on processors without AVX2.
BLOOD_CPU=generic blood build -o "$root/devboard"
install -Dm755 "$root/devboard" "$root/pkg/usr/bin/devboard"
install -Dm755 window/devboard-app "$root/pkg/usr/bin/devboard-app"
install -Dm644 packaging/devboard.desktop "$root/pkg/usr/share/applications/devboard.desktop"
install -Dm644 packaging/devboard.svg "$root/pkg/usr/share/icons/hicolor/scalable/apps/devboard.svg"
install -Dm644 README.md "$root/pkg/usr/share/doc/devboard/README.md"
install -Dm644 LICENSE "$root/pkg/usr/share/doc/devboard/copyright"
mkdir -p "$root/pkg/DEBIAN"
cat > "$root/pkg/DEBIAN/control" <<EOF
Package: devboard
Version: $version
Architecture: amd64
Maintainer: devboard <root@localhost>
Installed-Size: $(du -sk "$root/pkg/usr" | cut -f1)
Depends: libc6 (>= 2.34), xdg-utils, python3-gi, gir1.2-gtk-3.0, gir1.2-webkit2-4.1 (>= 2.44)
Recommends: gir1.2-ayatanaappindicator3-0.1
Conflicts: mrg
Replaces: mrg
Section: devel
Priority: optional
Description: GitLab merge request dashboard
 Shows the merge requests you created, in its own window, with their
 pipeline, approvals and whether they are ready to merge, and keeps the last list for when you are offline.
EOF
mkdir -p dist
dpkg-deb --root-owner-group --build "$root/pkg" "dist/devboard_${version}_amd64.deb"
