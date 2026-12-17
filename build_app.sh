#!/bin/bash
# build_app.sh - builds Mizzle.app (and Mizzle.zip) from Mizzle.swift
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
# OPTIONAL: playing mkv, avi, webm, wmv, flv and other formats macOS can't play.
#   Mizzle uses VLCKit (VideoLAN's player engine) for those. To turn it on:
#     1. Download VLCKit for macOS from VideoLAN (https://code.videolan.org/videolan/VLCKit , or the
#        "cocoapods/prod" folder on download.videolan.org: get the newest file named VLCKit-3.x.x-....tar.xz).
#     2. Unpack it (double-click the .tar.xz) and drop the unpacked folder, or just VLCKit.framework,
#        into this folder, next to Mizzle.swift. (If you only have the VLCKit source folder, VLCKit-master,
#        put that here instead: the script reads Packaging/VLCKit.json in it and downloads the built version.)
#     3. Run this script. It finds VLCKit.framework by itself, builds it into the app, and says so.
#   Without it the app still builds and works; only those extra formats are unavailable.

set -euo pipefail
cd "$(dirname "$0")"

SOURCE="Mizzle.swift"
APP_NAME="Mizzle"
BUNDLE_ID="com.example.Mizzle"
VERSION="1.0"
MIN_MACOS="13.0"

if [ ! -f "$SOURCE" ]; then
    echo "Error: $SOURCE not found next to this script." >&2
    exit 1
fi

# --- look for VLCKit (optional) -------------------------------------------------------------
VLC_FW=""
if [ -d "VLCKit.framework" ]; then
    VLC_FW="VLCKit.framework"
else
    VLC_FW="$(find . -maxdepth 6 -type d -name VLCKit.framework \
        -not -path "*ios*" -not -path "*tvos*" -not -path "*xros*" -not -path "*.app/*" 2>/dev/null | head -1 || true)"
fi

# If you only have VLCKit's source folder (VLCKit-master), its Packaging/VLCKit.json lists the ready-built
# download. Fetch the newest one once (kept in .vlc_download so it is not downloaded again).
if [ -z "$VLC_FW" ]; then
    JSON="$(find . -maxdepth 4 -name VLCKit.json -path "*Packaging*" 2>/dev/null | head -1 || true)"
    if [ -n "$JSON" ]; then
        URL="$(grep -o '"[0-9][^"]*" *: *"https[^"]*"' "$JSON" | sed 's/"\([^"]*\)" *: *"\(.*\)"/\1 \2/' | sort -V | tail -1 | cut -d' ' -f2 || true)"
        if [ -n "$URL" ]; then
            echo "Downloading VLCKit (one time): $URL"
            mkdir -p .vlc_download
            if [ ! -f ".vlc_download/vlckit.tar.xz" ]; then
                curl -L --fail -o ".vlc_download/vlckit.tar.xz" "$URL" || rm -f ".vlc_download/vlckit.tar.xz"
            fi
            if [ -f ".vlc_download/vlckit.tar.xz" ]; then
                tar -xf ".vlc_download/vlckit.tar.xz" -C ".vlc_download" || echo "  Could not unpack the download."
                VLC_FW="$(find .vlc_download -maxdepth 6 -type d -name VLCKit.framework \
                    -not -path "*ios*" -not -path "*tvos*" -not -path "*xros*" 2>/dev/null | head -1 || true)"
            else
                echo "  The download failed. Check your internet connection and try again."
            fi
        fi
    fi
fi

ARCHS=(arm64 x86_64)
EXTRA=()
if [ -n "$VLC_FW" ]; then
    VLC_FW="$(cd "$(dirname "$VLC_FW")" && pwd)/$(basename "$VLC_FW")"
    echo "Found VLCKit: $VLC_FW"
    xattr -cr "$VLC_FW" 2>/dev/null || true
    FW_ARCHS="$(lipo -archs "$VLC_FW/VLCKit" 2>/dev/null || echo "")"
    echo "  VLCKit architectures: ${FW_ARCHS:-unknown}"
    ARCHS=()
    case "$FW_ARCHS" in *arm64*) ARCHS+=(arm64) ;; esac
    case "$FW_ARCHS" in *x86_64*) ARCHS+=(x86_64) ;; esac
    if [ "${#ARCHS[@]}" -eq 0 ]; then
        echo "  Could not read VLCKit, building without it."
        VLC_FW=""
        ARCHS=(arm64 x86_64)
    else
        EXTRA=(-F "$(dirname "$VLC_FW")" -Xlinker -rpath -Xlinker "@executable_path/../Frameworks")
    fi
else
    echo "VLCKit not found: building without mkv/avi/webm support (see the notes at the top of this script)."
fi

echo "Cleaning old build..."
rm -rf "$APP_NAME.app" "$APP_NAME.zip" .build_tmp
mkdir -p .build_tmp

for arch in "${ARCHS[@]}"; do
    echo "Compiling for $arch..."
    swiftc -parse-as-library -O -target "$arch-apple-macos$MIN_MACOS" \
        ${EXTRA[@]+"${EXTRA[@]}"} \
        "$SOURCE" -o ".build_tmp/$APP_NAME-$arch"
done

echo "Creating the app..."
mkdir -p "$APP_NAME.app/Contents/MacOS" "$APP_NAME.app/Contents/Resources"
if [ "${#ARCHS[@]}" -eq 2 ]; then
    lipo -create ".build_tmp/$APP_NAME-arm64" ".build_tmp/$APP_NAME-x86_64" \
        -output "$APP_NAME.app/Contents/MacOS/$APP_NAME"
else
    cp ".build_tmp/$APP_NAME-${ARCHS[0]}" "$APP_NAME.app/Contents/MacOS/$APP_NAME"
    echo "  (built for ${ARCHS[0]} only, because that is all this VLCKit contains)"
fi

if [ -n "$VLC_FW" ]; then
    echo "Adding VLCKit to the app..."
    mkdir -p "$APP_NAME.app/Contents/Frameworks"
    ditto "$VLC_FW" "$APP_NAME.app/Contents/Frameworks/VLCKit.framework"
fi

# --- app icon (optional) --------------------------------------------------------------------
# Embeds Resources/Mizzle.icns and adds the icon keys to Info.plist, if an icon file is present.
ICON_PLIST=""
emit_icon_keys() {
    ICON_PLIST="    <key>CFBundleIconFile</key>
    <string>$APP_NAME</string>
    <key>CFBundleIconName</key>
    <string>$APP_NAME</string>"
}
ICON_PNG=""
if [ -f "$APP_NAME.icns" ]; then
    echo "Adding app icon ($APP_NAME.icns)..."
    cp "$APP_NAME.icns" "$APP_NAME.app/Contents/Resources/$APP_NAME.icns"
    emit_icon_keys
else
    for cand in "AppIcon.png" "icon.png" "$APP_NAME.png"; do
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
            if iconutil -c icns .iconset -o "$APP_NAME.app/Contents/Resources/$APP_NAME.icns" 2>/dev/null; then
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
    <string>Mizzle</string>
    <key>CFBundleIdentifier</key>
    <string>$BUNDLE_ID</string>
    <key>CFBundleExecutable</key>
    <string>$APP_NAME</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>$VERSION</string>
    <key>CFBundleVersion</key>
    <string>1</string>
$ICON_PLIST
    <key>LSMinimumSystemVersion</key>
    <string>$MIN_MACOS</string>
    <key>NSHighResolutionCapable</key>
    <true/>
    <key>NSPrincipalClass</key>
    <string>NSApplication</string>
    <key>NSMicrophoneUsageDescription</key>
    <string>Mizzle records voice memos and keeps them encrypted in your vault.</string>
    <key>NSSpeechRecognitionUsageDescription</key>
    <string>Mizzle can turn a voice memo into text on this Mac. The audio is not sent anywhere.</string>
</dict>
</plist>
PLIST

echo "Signing (ad-hoc, no Apple Developer account needed)..."
if [ -n "$VLC_FW" ]; then
    codesign --force --deep --sign - "$APP_NAME.app/Contents/Frameworks/VLCKit.framework"
fi
codesign --force --deep --sign - "$APP_NAME.app"

echo "Zipping for sharing..."
ditto -c -k --keepParent "$APP_NAME.app" "$APP_NAME.zip"

rm -rf .build_tmp

echo
echo "Done."
echo "  App: $(pwd)/$APP_NAME.app"
echo "  Zip: $(pwd)/$APP_NAME.zip  (send this to other people)"
if [ -n "$VLC_FW" ]; then echo "  Other video formats: ON (VLCKit included)"; else echo "  Other video formats: off (no VLCKit found)"; fi
