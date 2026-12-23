#!/bin/bash
# build_app.sh - builds "Mizzle Vault.app" (and "Mizzle Vault.zip") from Mizzle.swift
# Mizzle Vault (called Mizzle until 1.1) is the encrypted vault only. The music and video players are the separate apps
# Mizzle Audio and Mizzle Video, each with its own build.sh.
#
# Usage:
#   chmod +x build_app.sh
#   ./build_app.sh
#
# Put this script in the same folder as Mizzle.swift.
# Requires the Xcode Command Line Tools (xcode-select --install).
#
# OPTIONAL: an app icon. Drop one of these next to this script and it is baked into the app
#   (Dock and Finder), surviving every rebuild:
#     * Mizzle.icns            - used as-is, or
#     * AppIcon.png / icon.png - ideally 1024x1024; converted to .icns automatically.
#   Without one the app builds exactly as before, with the default icon.
#
set -euo pipefail
cd "$(dirname "$0")"

SOURCE="Mizzle.swift"
APP_NAME="Mizzle Vault"
EXEC_NAME="MizzleVault"
ICON_NAME="Mizzle"
# Still the ID from when the app was called Mizzle, on purpose: your settings are kept under it.
BUNDLE_ID="com.example.Mizzle"
VERSION="1.2"
MIN_MACOS="13.0"

if [ ! -f "$SOURCE" ]; then
    echo "Error: $SOURCE not found next to this script." >&2
    exit 1
fi

ARCHS=(arm64 x86_64)

echo "Cleaning old build..."
rm -rf "$APP_NAME.app" "$APP_NAME.zip" .build_tmp
mkdir -p .build_tmp

for arch in "${ARCHS[@]}"; do
    echo "Compiling for $arch..."
    swiftc -parse-as-library -O -target "$arch-apple-macos$MIN_MACOS" \
        "$SOURCE" -o ".build_tmp/$EXEC_NAME-$arch"
done

echo "Creating the app..."
mkdir -p "$APP_NAME.app/Contents/MacOS" "$APP_NAME.app/Contents/Resources"
lipo -create ".build_tmp/$EXEC_NAME-arm64" ".build_tmp/$EXEC_NAME-x86_64" \
    -output "$APP_NAME.app/Contents/MacOS/$EXEC_NAME"

# --- app icon (optional) --------------------------------------------------------------------
# Embeds Resources/Mizzle.icns and adds the icon keys to Info.plist, if an icon file is present.
ICON_PLIST=""
emit_icon_keys() {
    ICON_PLIST="    <key>CFBundleIconFile</key>
    <string>$ICON_NAME</string>
    <key>CFBundleIconName</key>
    <string>$ICON_NAME</string>"
}
ICON_PNG=""
if [ -f "$ICON_NAME.icns" ]; then
    echo "Adding app icon ($ICON_NAME.icns)..."
    cp "$ICON_NAME.icns" "$APP_NAME.app/Contents/Resources/$ICON_NAME.icns"
    emit_icon_keys
else
    for cand in "AppIcon.png" "icon.png" "$ICON_NAME.png"; do
        if [ -f "$cand" ]; then ICON_PNG="$cand"; break; fi
    done
    if [ -n "$ICON_PNG" ]; then
        if command -v iconutil >/dev/null 2>&1 && command -v sips >/dev/null 2>&1; then
            echo "Building app icon from $ICON_PNG..."
            rm -rf .iconset && mkdir -p .iconset
            for s in 16 32 128 256 512; do
                sips -z "$s" "$s"           "$ICON_PNG" --out ".iconset/icon_${s}x${s}.png"    >/dev/null 2>&1 || true
                sips -z "$((s*2))" "$((s*2))" "$ICON_PNG" --out ".iconset/icon_${s}x${s}@2x.png" >/dev/null 2>&1 || true
            done
            if iconutil -c icns .iconset -o "$APP_NAME.app/Contents/Resources/$ICON_NAME.icns" 2>/dev/null; then
                emit_icon_keys
            else
                echo "  Could not build the icon (iconutil failed); building without a custom icon."
            fi
            rm -rf .iconset
        else
            echo "  Found $ICON_PNG but sips/iconutil are missing; building without a custom icon."
        fi
    fi
fi

echo "Writing Info.plist..."
cat > "$APP_NAME.app/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleName</key>
    <string>$APP_NAME</string>
    <key>CFBundleDisplayName</key>
    <string>$APP_NAME</string>
    <key>CFBundleIdentifier</key>
    <string>$BUNDLE_ID</string>
    <key>CFBundleExecutable</key>
    <string>$EXEC_NAME</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>$VERSION</string>
    <key>CFBundleVersion</key>
    <string>3</string>
$ICON_PLIST
    <key>LSMinimumSystemVersion</key>
    <string>$MIN_MACOS</string>
    <key>NSHighResolutionCapable</key>
    <true/>
    <key>NSPrincipalClass</key>
    <string>NSApplication</string>
    <key>NSMicrophoneUsageDescription</key>
    <string>Mizzle Vault records voice memos and keeps them encrypted in your vault.</string>
    <key>NSSpeechRecognitionUsageDescription</key>
    <string>Mizzle Vault can turn a voice memo into text on this Mac. The audio is not sent anywhere.</string>
</dict>
</plist>
PLIST

echo "Signing (ad-hoc, no Apple Developer account needed)..."
codesign --force --deep --sign - "$APP_NAME.app"

echo "Zipping for sharing..."
ditto -c -k --keepParent "$APP_NAME.app" "$APP_NAME.zip"

rm -rf .build_tmp

echo
echo "Done."
echo "  App: $(pwd)/$APP_NAME.app"
echo "  Zip: $(pwd)/$APP_NAME.zip  (send this to other people)"
