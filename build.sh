#!/bin/bash
swiftc -o Resoluter Resoluter.swift -framework Cocoa
mkdir -p Resoluter.app/Contents/MacOS
mkdir -p Resoluter.app/Contents/Resources
cp Resoluter Resoluter.app/Contents/MacOS/
cp Info.plist Resoluter.app/Contents/
if [ -f AppIcon.icns ]; then
    cp AppIcon.icns Resoluter.app/Contents/Resources/
fi
echo "Built Resoluter.app"
