#!/bin/bash
# Assemble a self-contained ScummVM.app from a configured, built source tree.
# Usage: package-macos.sh <source-dir> <build-dir>
# The build dir must contain the dynamically linked `scummvm` binary.
set -euo pipefail

src="$1"
build="$2"
app="$build/ScummVM.app"
res="$app/Contents/Resources"
data="$src/dists/engine-data"

rm -rf "$app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Frameworks" "$res"
printf "APPL????" > "$app/Contents/PkgInfo"
sed -e 's/$(PRODUCT_BUNDLE_IDENTIFIER)/org.scummvm.app/' \
  "$src/dists/macosx/Info.plist" > "$app/Contents/Info.plist"
cp "$src/icons/scummvm.icns" "$res/"
cp "$src"/gui/themes/*.zip "$src"/gui/themes/*.dat "$res/"
cp "$data"/{achievements.dat,classicmacfonts.dat,encoding.dat,macgui.dat} \
  "$data"/{helpdialog.zip,grim-patch.lab,monkey4-patch.m4b} "$res/"
mkdir -p "$res/shaders"
cp "$src"/engines/grim/shaders/* "$res/shaders/"
cp "$build/scummvm" "$app/Contents/MacOS/scummvm"
strip "$app/Contents/MacOS/scummvm"

dylibbundler -b -cd -of \
  -x "$app/Contents/MacOS/scummvm" \
  -d "$app/Contents/Frameworks" \
  -p @executable_path/../Frameworks

codesign -s - --deep --force "$app"
if otool -L "$app/Contents/MacOS/scummvm" | grep -E '/opt/homebrew|/usr/local'; then
  echo "bundle still links to Homebrew libraries" >&2
  exit 1
fi
codesign --verify --deep "$app"
