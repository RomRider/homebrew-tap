#!/bin/sh
# Write the formula for the latest release of MA-TUI.
# Releases have a build for ARM64 since 2.1.0; without one the formula says so.
set -eu
releases=https://github.com/RomRider/ma-tui/releases
latest=$(curl -fsSLI -o /dev/null -w '%{url_effective}' "$releases/latest")
version=${latest##*/tag/v}
case $version in
'' | *[!0-9.]*) echo "Unexpected version: $version" >&2; exit 1 ;;
esac
# SUMS names a file to use in place of the release's, to try this script.
sums=$(if [ -n "${SUMS:-}" ]; then cat "$SUMS"; else curl -fsSL "$releases/download/v$version/SHA256SUMS"; fi)

source_for() {
    name=ma-tui-v$version-linux-$1.tar.gz
    sum=$(echo "$sums" | awk -v name="$name" '$2 == name { print $1 }')
    [ "${#sum}" -eq 64 ] || return 1
    echo "url \"$releases/download/v$version/$name\""
    echo "sha256 \"$sum\""
}

intel=$(source_for x86_64) || { echo "No checksum for x86-64" >&2; exit 1; }
if arm=$(source_for aarch64); then
    sources=$(
        echo '  depends_on :linux'
        echo
        echo '  on_intel do'
        echo "$intel" | sed 's/^/    /'
        echo '  end'
        echo
        echo '  on_arm do'
        echo "$arm" | sed 's/^/    /'
        echo '  end'
    )
    top="  version \"$version\"
"
else
    sources='  depends_on arch: :x86_64
  depends_on :linux'
    top="$(echo "$intel" | sed 's/^/  /')
"
fi
{
    sed '/^  homepage /q' Formula/ma-tui.rb
    printf %s "$top"
    echo '  license "MIT"'
    echo
    echo "$sources"
    echo
    sed -n '/^  def install/,$p' Formula/ma-tui.rb
} >Formula/ma-tui.rb.new
mv Formula/ma-tui.rb.new Formula/ma-tui.rb
echo "$version"
