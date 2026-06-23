#!/bin/bash
set -e

echo "=== Building Markdown Reader macOS App ==="

# 1. Clean previous build
echo "Cleaning up old build..."
rm -rf "Markdown Reader.app"
rm -f "Markdown Reader"

# 2. Compile Swift sources
echo "Compiling Swift source files..."
swiftc -parse-as-library \
       -O \
       -sdk "$(xcrun --show-sdk-path --sdk macosx)" \
       Sources/*.swift \
       -o "Markdown Reader"

# 3. Create app bundle structure
echo "Creating app bundle structure..."
mkdir -p "Markdown Reader.app/Contents/MacOS"
mkdir -p "Markdown Reader.app/Contents/Resources"

# 4. Move binary to app bundle
mv "Markdown Reader" "Markdown Reader.app/Contents/MacOS/"

# 5. Create Info.plist
echo "Generating Info.plist..."
cat << 'EOF' > "Markdown Reader.app/Contents/Info.plist"
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleDevelopmentRegion</key>
    <string>en</string>
    <key>CFBundleExecutable</key>
    <string>Markdown Reader</string>
    <key>CFBundleIdentifier</key>
    <string>com.kavin.markdownreader</string>
    <key>CFBundleInfoDictionaryVersion</key>
    <string>6.0</string>
    <key>CFBundleName</key>
    <string>Markdown Reader</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>1.0</string>
    <key>CFBundleVersion</key>
    <string>1</string>
    <key>LSMinimumSystemVersion</key>
    <string>13.0</string>
    <key>NSPrincipalClass</key>
    <string>NSApplication</string>
    <key>NSHighResolutionCapable</key>
    <true/>
</dict>
EOF

chmod +x "Markdown Reader.app/Contents/MacOS/Markdown Reader"

echo "=== Build Completed Successfully! ==="
echo "You can run the app with: open 'Markdown Reader.app'"
