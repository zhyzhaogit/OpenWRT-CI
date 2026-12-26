#!/usr/bin/env bash
set -euo pipefail

# Check built-ins after defconfig and the actual package set before publishing.
case "$1" in
    *.config)
        grep -Fxq 'CONFIG_TARGET_DEVICE_qualcommax_ipq60xx_DEVICE_jdcloud_re-cs-02=y' "$1" ||
            { echo "::error::Wrong Athena device profile"; exit 1; }
        packages=$(sed -n 's/^CONFIG_PACKAGE_\(.*\)=y$/\1/p' "$1")
        ;;
    *.manifest) packages=$(awk '$2 == "-" {print $1}' "$1") ;;
    *) echo "Expected .config or .manifest" >&2; exit 1 ;;
esac

for required in nikki luci-app-nikki luci-i18n-nikki-zh-cn mihomo-meta dnsmasq-full; do
    grep -Fxq "$required" <<< "$packages" ||
        { echo "::error::Missing $required in $1"; exit 1; }
done

forbidden='^(luci-(app|i18n)-)?(homeproxy|momo|openclash|passwall2?|sing-box|netspeedtest|xray|v2ray|shadowsocks|shadowsocksr|simple-obfs)(-|$)'
if grep -E "$forbidden" <<< "$packages"; then
    echo "::error::Unexpected proxy or speed test package in $1"
    exit 1
fi
echo "Nikki package check passed for $1"
