#!/bin/bash
set -e
BUILD_DIR="build_deb"
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR/DEBIAN"
mkdir -p "$BUILD_DIR/usr/bin"

# Copy control file
cp debian/control "$BUILD_DIR/DEBIAN/control"

# Copy binary script
cp bin/portquarry "$BUILD_DIR/usr/bin/portquarry"
chmod 755 "$BUILD_DIR/usr/bin/portquarry"

# Build deb package using dpkg-deb
dpkg-deb --build "$BUILD_DIR" portquarry-ios12-iphone5s_1.0.0-1_iphoneos-arm.deb
rm -rf "$BUILD_DIR"
echo "Successfully built portquarry-ios12-iphone5s_1.0.0-1_iphoneos-arm.deb"
