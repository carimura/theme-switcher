#!/bin/bash
set -e
cd "$(dirname "$0")"
APP="ThemeSwitcher.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS"
swiftc -O main.swift -o "$APP/Contents/MacOS/ThemeSwitcher"
cp Info.plist "$APP/Contents/"
echo "Built $APP — run with: open $APP"
