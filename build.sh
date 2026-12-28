#!/bin/bash
set -e
cd "$(dirname "$0")"
SDK=$(xcrun --sdk iphoneos --show-sdk-path)
rm -rf Payload H4Outlast-unsigned.ipa
mkdir -p Payload/H4Outlast.app
swiftc -parse-as-library -sdk "$SDK" -target arm64-apple-ios16.0 -O -framework SwiftUI -o Payload/H4Outlast.app/H4Outlast main.swift
ibtool --compile Payload/H4Outlast.app/LaunchScreen.storyboardc LaunchScreen.storyboard
cp Info.plist Payload/H4Outlast.app/Info.plist
cp AppIcon*.png Payload/H4Outlast.app/
printf 'APPL????' > Payload/H4Outlast.app/PkgInfo
zip -r H4Outlast-unsigned.ipa Payload
ls -lh H4Outlast-unsigned.ipa
