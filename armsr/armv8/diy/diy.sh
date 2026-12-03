#!/bin/bash

# Clone packages
git clone https://github.com/daeuniverse/openwrt-packages --single-branch --depth=1 clone/honkpkg
git clone https://github.com/ophub/luci-app-amlogic --single-branch --depth=1 clone/amlogic
git clone https://github.com/Openwrt-Passwall/openwrt-passwall --depth=1 clone/passwall
git clone https://github.com/Zerogiven-OpenWRT-Packages/luci-app-podman --single-branch --depth=1 feeds/luci/applications/luci-app-podman

# Adjust packages
rm -rf feeds/luci/applications/luci-app-dae feeds/packages/net/dae
rm -rf feeds/luci/applications/luci-app-honk feeds/luci/applications/luci-app-passwall feeds/packages/net/honk
cp -rf clone/amlogic/luci-app-amlogic clone/honkpkg/luci-app-honk clone/passwall/luci-app-passwall feeds/luci/applications/
cp -rf clone/honkpkg/luci-lib-daeuniverse feeds/luci/libs/
cp -rf clone/honkpkg/honk clone/honkpkg/vmlinux-btf-builtin feeds/packages/net/
sed -i '/luci-app-attendedsysupgrade/d' feeds/luci/collections/luci/Makefile
sed -i 's/--set=llvm.download-ci-llvm=true/--set=llvm.download-ci-llvm=false/' feeds/packages/lang/rust/Makefile
grep -E '^(PKG_VERSION|PKG_HASH):=' feeds/packages/lang/rust/Makefile

# Clean packages
rm -rf clone
