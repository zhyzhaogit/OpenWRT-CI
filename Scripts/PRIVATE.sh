#!/bin/bash

# Bandix 实时流量/连接/DNS 监控
rm -rf ./package/bandix ./package/luci-app-bandix
clone_package timsaya/openwrt-bandix main /tmp/openwrt-bandix || exit 1
cp -rf /tmp/openwrt-bandix/openwrt-bandix ./package/bandix
rm -rf /tmp/openwrt-bandix

clone_package timsaya/luci-app-bandix main /tmp/luci-app-bandix || exit 1
cp -rf /tmp/luci-app-bandix/luci-app-bandix ./package/luci-app-bandix
rm -rf /tmp/luci-app-bandix

# eMMC 闪存健康度监控 (移除不兼容的 luci-js-deps 依赖)
rm -rf ./package/luci-app-emmc-health
clone_package adminchenyu/eMMC-Health main ./package/luci-app-emmc-health || exit 1
sed -i 's/ +luci-js-deps//g' ./package/luci-app-emmc-health/Makefile

# Lucky 全能公网/IPv6/反代/DDNS 工具箱
rm -rf ./package/lucky ./package/luci-app-lucky
clone_package gdy666/luci-app-lucky main /tmp/luci-app-lucky || exit 1
cp -rf /tmp/luci-app-lucky/lucky ./package/lucky
cp -rf /tmp/luci-app-lucky/luci-app-lucky ./package/luci-app-lucky
rm -rf /tmp/luci-app-lucky
