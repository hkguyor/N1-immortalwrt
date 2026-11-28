#!/bin/bash

# Clone packages
git clone https://github.com/daeuniverse/openwrt-packages --single-branch --depth=1 clone/honkpkg
git clone https://github.com/ophub/luci-app-amlogic --single-branch --depth=1 clone/amlogic
git clone https://github.com/Openwrt-Passwall/openwrt-passwall --depth=1 clone/passwall
git clone https://github.com/Zerogiven-OpenWRT-Packages/luci-app-podman --single-branch --depth=1 feeds/luci/applications/luci-app-podman

# Adjust packages
# 清理舊 dae 殘留，避免 dae 與 honk 共存
rm -rf feeds/luci/applications/luci-app-dae feeds/packages/net/dae
rm -rf feeds/luci/applications/luci-app-honk feeds/luci/applications/luci-app-passwall feeds/packages/net/honk
cp -rf clone/amlogic/luci-app-amlogic clone/honkpkg/luci-app-honk clone/passwall/luci-app-passwall feeds/luci/applications/
cp -rf clone/honkpkg/luci-lib-daeuniverse feeds/luci/libs/
cp -rf clone/honkpkg/honk clone/honkpkg/vmlinux-btf-builtin feeds/packages/net/
HONK_VER=$(grep -m1 -E '^(PKG_VERSION|HONK_VERSION):=' feeds/packages/net/honk/Makefile | sed -E 's/.*:= *//; s/[[:space:]]//g')
[ -n "$HONK_VER" ] || { echo 'diy: failed to parse HONK_VER from honk Makefile'; exit 1; }
git clone --branch "v${HONK_VER}" --depth=1 https://github.com/daeuniverse/honk feeds/packages/net/honk/src
sed -i '/luci-app-attendedsysupgrade/d' feeds/luci/collections/luci/Makefile
sed -i 's/--set=llvm.download-ci-llvm=true/--set=llvm.download-ci-llvm=false/' feeds/packages/lang/rust/Makefile

# Clean packages
rm -rf clone
