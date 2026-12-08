#!/bin/bash

# Bandix 实时流量/连接/DNS 监控
rm -rf ./package/bandix ./package/luci-app-bandix
git clone --depth=1 --single-branch --branch main https://github.com/timsaya/openwrt-bandix.git /tmp/openwrt-bandix
cp -rf /tmp/openwrt-bandix/openwrt-bandix ./package/bandix
rm -rf /tmp/openwrt-bandix

git clone --depth=1 --single-branch --branch main https://github.com/timsaya/luci-app-bandix.git /tmp/luci-app-bandix
cp -rf /tmp/luci-app-bandix/luci-app-bandix ./package/luci-app-bandix
rm -rf /tmp/luci-app-bandix

# eMMC 闪存健康度监控 (移除不兼容的 luci-js-deps 依赖)
rm -rf ./package/luci-app-emmc-health
git clone --depth=1 --single-branch --branch main https://github.com/adminchenyu/eMMC-Health.git ./package/luci-app-emmc-health
sed -i 's/ +luci-js-deps//g' ./package/luci-app-emmc-health/Makefile

# Lucky 全能公网/IPv6/反代/DDNS 工具箱
rm -rf ./package/lucky ./package/luci-app-lucky
git clone --depth=1 --single-branch --branch main https://github.com/gdy666/luci-app-lucky.git /tmp/luci-app-lucky
cp -rf /tmp/luci-app-lucky/lucky ./package/lucky
cp -rf /tmp/luci-app-lucky/luci-app-lucky ./package/luci-app-lucky
rm -rf /tmp/luci-app-lucky

# 补齐 PassWall2 可能缺失的 geoview / tcping 依赖（仅在 feeds 中不存在时拉取）
if [ -z "$(find ./feeds/packages/ ./package/ -maxdepth 4 -type d -name 'geoview' 2>/dev/null)" ] || [ -z "$(find ./feeds/packages/ ./package/ -maxdepth 4 -type d -name 'tcping' 2>/dev/null)" ]; then
	git clone --depth=1 --single-branch --branch main https://github.com/Openwrt-Passwall/openwrt-passwall-packages.git /tmp/passwall-packages
	[ -z "$(find ./feeds/packages/ ./package/ -maxdepth 4 -type d -name 'geoview' 2>/dev/null)" ] && cp -rf /tmp/passwall-packages/geoview ./package/geoview
	[ -z "$(find ./feeds/packages/ ./package/ -maxdepth 4 -type d -name 'tcping' 2>/dev/null)" ] && cp -rf /tmp/passwall-packages/tcping ./package/tcping
	rm -rf /tmp/passwall-packages
fi
