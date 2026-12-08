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
