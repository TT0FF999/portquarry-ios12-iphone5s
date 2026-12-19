#!/bin/bash
set -e

# Ensure correct permissions on maintainer scripts in DEBIAN/
if [ -d "pkg_portquarry/DEBIAN" ]; then
    chmod 755 pkg_portquarry/DEBIAN/* || true
fi

# Build the official PortQuarry .deb package from pkg_portquarry staging directory
dpkg-deb --build pkg_portquarry portquarry-ios12-iphone5s_1.0.0-1_iphoneos-arm.deb
echo "Successfully built official PortQuarry .deb package!"
