# 項目簡介
使用 ImmortalWrt 25.12 源碼編譯，適配斐訊 N1 旁路由模式，不具備 PPPoE、WiFi 相關功能。<br>

## 默認設定

- 管理 IP：`192.168.50.99`
- 密碼：`無`
- 網關 / DNS：`192.168.50.1`
- DHCP：`關閉`

## 固件包含下列 luci-app：<br>

- [`luci-app-argon-config`](https://github.com/jerrykuku/luci-app-argon-config)<br>
- [`luci-app-amlogic`](https://github.com/ophub/luci-app-amlogic)<br>
- `luci-app-homeproxy`<br>
- `luci-app-openclash`<br>
- [`luci-app-passwall`](https://github.com/Openwrt-Passwall/openwrt-passwall)<br>
- [`luci-app-podman`](https://github.com/Zerogiven-OpenWRT-Packages/luci-app-podman)<br>
- `luci-app-samba4`<br>
- `luci-app-ttyd`<br>
- `luci-app-vlmcsd`<br>

## 首次開機自動安裝

第一次開機請連接網絡確保可正常 `上網` ，後台自動下載安裝（請等待幾分鐘）：

- N1：[`honk`](https://github.com/daeuniverse/honk) + [`luci-app-honk`](https://github.com/QiuSimons/luci-app-daeuniverse) + [`tailscale`](https://github.com/GuNanOvO/openwrt-tailscale)

## 可選

連上網絡開機等兩分鐘左右 SSH 連接 192.168.50.99 默認 root 無密碼，輸入 `cat /tmp/auto-install.log`，看到最後顯示 `auto-install done` 便是安裝完成。
如沒看到最後顯示 `auto-install done` 應該是安裝還沒完成，多等一會再次輸入 `cat /tmp/auto-install.log`。
初次開機無法連網或需修改 IP，可先改好 IP 接回自家網絡後再次開機（請等待幾分鐘），後台會繼續下載安裝。

## honk / doona

- doona 面板：`http://192.168.50.99:9527/`
- 第一次打開要建管理員帳號

## 致謝

本項目基於 [`ImmortalWrt-25.12`](https://github.com/immortalwrt/immortalwrt/tree/openwrt-25.12) 源碼編譯，使用 ophub 的[`腳本`](https://github.com/ophub/amlogic-s9xxx-openwrt)和 flippy 的[`核心`](https://github.com/ophub/kernel/releases/tag/kernel_flippy)打包成完整韌體，感謝 [`nantayo`](https://github.com/nantayo) 和開發者們的無私分享。<br>
`flippy` 固件的更多細節參考[`恩山論壇`](https://www.right.com.cn/forum/thread-4076037-1-1.html)。
