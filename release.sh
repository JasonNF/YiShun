#!/bin/zsh
# YiShun 发版：编译未签名 IPA → 上传 GitHub Release（所有人下载后自签安装）
# 需要：Xcode 26+、xcodegen、gh（已登录）、Vendor/VLCKit 二进制（./scripts/fetch-vlckit.sh）
# 维护者本机若有 release.local.sh（不入库，含个人签名 / OTA 配置），会改为执行它。
set -e
cd "$(dirname "$0")"
[ -x ./release.local.sh ] && exec ./release.local.sh "$@"
VER=$(grep -E '^ +MARKETING_VERSION:' project.yml | head -1 | awk '{print $2}')
xcodegen generate >/dev/null
DD=${TMPDIR:-/tmp}/dd-yishun-rel
xcodebuild -project YiShun.xcodeproj -scheme YiShun -configuration Release -sdk iphoneos \
  -destination 'generic/platform=iOS' -derivedDataPath "$DD" build CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO -quiet
APP="$DD/Build/Products/Release-iphoneos/YiShun.app"
BUILD=$(plutil -extract CFBundleVersion raw "$APP/Info.plist")
TAG="v$VER-build$BUILD"
IPA="build/一瞬-$VER-build$BUILD-unsigned.ipa"
python3 scripts/package_unsigned.py "$APP" build
if command -v gh >/dev/null; then
  gh release create "$TAG" "$IPA" --title "一瞬 $VER ($BUILD)" --notes "安装方法见 README"
fi
