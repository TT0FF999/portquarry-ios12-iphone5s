#!/bin/bash
set -e
# Build the official PortQuarry .deb package from pkg_portquarry staging directory
dpkg-deb --build pkg_portquarry portquarry-ios12-iphone5s_1.0.0-1_iphoneos-arm.deb
echo "Successfully built official PortQuarry .deb package!"
