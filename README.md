# 項目簡介
本固件適配斐訊 N1 旁路由模式，追求輕量，不具備 PPPoE、WiFi 相關功能。<br>
固件僅包含默認皮膚以及下列 luci-app：<br>
[luci-app-amlogic](https://github.com/ophub/luci-app-amlogic)：系統更新、文件傳輸、CPU 調頻等<br>
luci-app-homeproxy<br>
[luci-app-honk](https://github.com/daeuniverse/honk)：基於eBPF分流的代理工具，集mihomo、sing-box、dae優點於一身。<br>
luci-app-openclash<br>
[luci-app-passwall](https://github.com/Openwrt-Passwall/openwrt-passwall)：傳統代理工具。內存占用稍低、簡單易用。<br>
[luci-app-podman](https://github.com/Zerogiven-OpenWRT-Packages/luci-app-podman)：容器管理<br>
luci-app-samba4：存儲共享<br>
luci-app-ttyd<br>
luci-app-vlmcsd

***
# 致謝
本項目基於 [ImmortalWrt-25.12](https://github.com/immortalwrt/immortalwrt/tree/openwrt-25.12) 源碼編譯，使用 ophub 的[腳本](https://github.com/ophub/amlogic-s9xxx-openwrt)和 flippy 的[內核](https://github.com/ophub/kernel/releases/tag/kernel_flippy)打包成完整固件，感謝 [nantayo](https://github.com/nantayo) 和開發者們的無私分享。<br>
flippy 固件的更多細節參考[恩山論壇帖子](https://www.right.com.cn/forum/thread-4076037-1-1.html)。
