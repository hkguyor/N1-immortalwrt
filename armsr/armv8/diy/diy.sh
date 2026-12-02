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
# Rust 1.96 不支援 aya 0.15 / 0.16，必須升級到 1.98
sed -i -E 's/^PKG_VERSION:=.*/PKG_VERSION:=1.98.0/' feeds/packages/lang/rust/Makefile
sed -i -E 's/^PKG_HASH:=.*/PKG_HASH:=skip/' feeds/packages/lang/rust/Makefile
# 1.98 先嘗試用 CI 預編譯 LLVM，避免本地編譯 LLVM 耗時過長
sed -i 's/--set=llvm.download-ci-llvm=false/--set=llvm.download-ci-llvm=true/' feeds/packages/lang/rust/Makefile
grep -E '^(PKG_VERSION|PKG_HASH):=' feeds/packages/lang/rust/Makefile

# Clean packages
rm -rf clone
