#!/bin/zsh
set -euo pipefail

SOURCE_DIR="${0:A:h}"
PROJECT_DIR="${SOURCE_DIR:h}"
APP="$PROJECT_DIR/PacMan.app"
CONTENTS="$APP/Contents"
MACOS="$CONTENTS/MacOS"
RESOURCES="$CONTENTS/Resources"
WORK="$SOURCE_DIR/build"
ICONSET="$WORK/AppIcon.iconset"

mkdir -p "$MACOS" "$RESOURCES" "$ICONSET"
cp "$SOURCE_DIR/index.html" "$RESOURCES/index.html"
cp "$SOURCE_DIR/src/Info.plist" "$CONTENTS/Info.plist"
cp "$SOURCE_DIR/src/make_icon.swift" "$WORK/make_icon.swift"

# Keep the mobile/WebView builds on exactly the same game code.
cp "$SOURCE_DIR/index.html" "$SOURCE_DIR/android/app/src/main/assets/index.html"
cp "$SOURCE_DIR/index.html" "$SOURCE_DIR/ios/PacMan/index.html"

(cd "$WORK" && swift make_icon.swift)
cp "$ICONSET/icon_512x512@2x.png" "$SOURCE_DIR/assets/icon.png"

sips -Z 16 "$ICONSET/icon_512x512@2x.png" --out "$ICONSET/icon_16x16.png" >/dev/null
sips -Z 32 "$ICONSET/icon_512x512@2x.png" --out "$ICONSET/icon_16x16@2x.png" >/dev/null
cp "$ICONSET/icon_16x16@2x.png" "$ICONSET/icon_32x32.png"
sips -Z 64 "$ICONSET/icon_512x512@2x.png" --out "$ICONSET/icon_32x32@2x.png" >/dev/null
sips -Z 128 "$ICONSET/icon_512x512@2x.png" --out "$ICONSET/icon_128x128.png" >/dev/null
sips -Z 256 "$ICONSET/icon_512x512@2x.png" --out "$SOURCE_DIR/assets/icon.png" >/dev/null
cp "$SOURCE_DIR/assets/icon.png" "$ICONSET/icon_128x128@2x.png"
cp "$ICONSET/icon_128x128@2x.png" "$ICONSET/icon_256x256.png"
sips -Z 512 "$ICONSET/icon_512x512@2x.png" --out "$ICONSET/icon_256x256@2x.png" >/dev/null
cp "$ICONSET/icon_256x256@2x.png" "$ICONSET/icon_512x512.png"
iconutil -c icns "$ICONSET" -o "$RESOURCES/AppIcon.icns"

swiftc -O -target "$(uname -m)-apple-macosx13.0" "$SOURCE_DIR/src/main.swift" -o "$MACOS/PacMan" -framework AppKit -framework WebKit
chmod +x "$MACOS/PacMan"

# Application signing cannot include editor/finder access-control xattrs.
find "$APP" -print0 | xargs -0 xattr -c
codesign --force --sign - "$APP" >/dev/null
xattr -c "$APP"
codesign --verify --deep --strict "$APP"

print "Built PacMan.app with credits for Asad Rashid."
print "Double-click $APP to play."
