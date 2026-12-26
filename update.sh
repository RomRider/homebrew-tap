#!/bin/sh
# Point the formula at the latest release of MA-TUI.
set -eu
releases=https://github.com/RomRider/ma-tui/releases
latest=$(curl -fsSLI -o /dev/null -w '%{url_effective}' "$releases/latest")
version=${latest##*/tag/v}
case $version in
'' | *[!0-9.]*) echo "Unexpected version: $version" >&2; exit 1 ;;
esac
name=ma-tui-v$version-linux-x86_64.tar.gz
sum=$(curl -fsSL "$releases/download/v$version/SHA256SUMS" | awk -v name="$name" '$2 == name { print $1 }')
[ "${#sum}" -eq 64 ] || { echo "No checksum for $name" >&2; exit 1; }
sed -i \
    -e "s|^  url .*|  url \"$releases/download/v$version/$name\"|" \
    -e "s|^  sha256 .*|  sha256 \"$sum\"|" \
    Formula/ma-tui.rb
echo "$version"
