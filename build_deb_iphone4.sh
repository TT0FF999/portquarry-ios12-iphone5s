#!/bin/bash
set -e
BUILD_DIR="build_iphone4"
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR/DEBIAN"
mkdir -p "$BUILD_DIR/usr/bin"

cp debian_iphone4/control "$BUILD_DIR/DEBIAN/control"
cp bin/portquarry_iphone4 "$BUILD_DIR/usr/bin/portquarry"
chmod 755 "$BUILD_DIR/usr/bin/portquarry"
chmod 755 "$BUILD_DIR/DEBIAN"/* || true

dpkg-deb -Zgzip --build "$BUILD_DIR" portquarry-ios6.0-iphone4_1.0.0-1_iphoneos-arm.deb
rm -rf "$BUILD_DIR"
echo "Successfully built native iPhone 4 iOS 6.0 .deb package!"
