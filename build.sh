#!/bin/bash
swiftc -o ResolutionSwitcher ResolutionSwitcher.swift -framework Cocoa
mkdir -p ResolutionSwitcher.app/Contents/MacOS
mkdir -p ResolutionSwitcher.app/Contents/Resources
cp ResolutionSwitcher ResolutionSwitcher.app/Contents/MacOS/
cp Info.plist ResolutionSwitcher.app/Contents/
if [ -f AppIcon.icns ]; then
    cp AppIcon.icns ResolutionSwitcher.app/Contents/Resources/
fi
echo "Built ResolutionSwitcher.app"
