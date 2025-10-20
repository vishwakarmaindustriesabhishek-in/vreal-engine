#!/bin/bash

# vReal Engine Logo Replacement Script
# Copyright © 2025 Vishwakarma Industries

set -e

echo "=================================================="
echo "vReal Engine - Logo & Icon Replacement"
echo "=================================================="
echo ""

# Source directory with new logos
SOURCE_DIR="/home/vishwakarma/Documents/vReal engine"
WORK_DIR="/home/vishwakarma/blender"

# Check if source files exist
if [ ! -d "$SOURCE_DIR" ]; then
    echo "ERROR: Source directory not found: $SOURCE_DIR"
    exit 1
fi

echo "Installing ImageMagick for image processing..."
sudo apt-get update -qq
sudo apt-get install -y imagemagick inkscape icnsutils > /dev/null 2>&1

echo ""
echo "Source Logo Files:"
ls -lh "$SOURCE_DIR"/*.{png,svg} 2>/dev/null || true
echo ""

# Use the SVG logo as primary source
PRIMARY_LOGO="$SOURCE_DIR/vreal enginewith txt.svg"
PRIMARY_PNG="$SOURCE_DIR/Airbrush-Image-Enhancer-1760938462971.png"
SMALL_LOGO="$SOURCE_DIR/real.png"

cd "$WORK_DIR"

echo "=================================================="
echo "Step 1: Replacing SVG Logos"
echo "=================================================="

# Replace SVG logos
echo "→ Copying main SVG logo..."
cp "$PRIMARY_LOGO" "./release/datafiles/icons_svg/vreal_logo_large.svg"
cp "$PRIMARY_LOGO" "./release/datafiles/icons_svg/vreal.svg"
cp "$PRIMARY_LOGO" "./release/freedesktop/icons/scalable/apps/vreal.svg"
cp "$PRIMARY_LOGO" "./doc/python_api/static/vreal_logo.svg"

# Create symbolic icon (use simplified SVG copy)
echo "→ Creating symbolic icon..."
cp "$PRIMARY_LOGO" "./release/freedesktop/icons/symbolic/apps/vreal-symbolic.svg"

echo ""
echo "=================================================="
echo "Step 2: Creating Windows Icons (.ico)"
echo "=================================================="

echo "→ Generating Windows application icon..."
# Create multi-resolution ICO file
convert "$PRIMARY_PNG" \
    \( -clone 0 -resize 16x16 \) \
    \( -clone 0 -resize 32x32 \) \
    \( -clone 0 -resize 48x48 \) \
    \( -clone 0 -resize 64x64 \) \
    \( -clone 0 -resize 128x128 \) \
    \( -clone 0 -resize 256x256 \) \
    -delete 0 "./release/windows/icons/winvreal.ico"

echo "→ Generating Windows file icon..."
convert "$PRIMARY_PNG" \
    \( -clone 0 -resize 16x16 \) \
    \( -clone 0 -resize 32x32 \) \
    \( -clone 0 -resize 48x48 \) \
    \( -clone 0 -resize 64x64 \) \
    \( -clone 0 -resize 128x128 \) \
    \( -clone 0 -resize 256x256 \) \
    -delete 0 "./release/windows/icons/winvrealfile.ico"

echo ""
echo "=================================================="
echo "Step 3: Creating macOS Icons (.icns)"
echo "=================================================="

echo "→ Generating macOS application icon..."
# Create iconset directory
mkdir -p /tmp/vreal.iconset

# Generate all required sizes for macOS
convert "$PRIMARY_PNG" -resize 16x16 /tmp/vreal.iconset/icon_16x16.png
convert "$PRIMARY_PNG" -resize 32x32 /tmp/vreal.iconset/icon_16x16@2x.png
convert "$PRIMARY_PNG" -resize 32x32 /tmp/vreal.iconset/icon_32x32.png
convert "$PRIMARY_PNG" -resize 64x64 /tmp/vreal.iconset/icon_32x32@2x.png
convert "$PRIMARY_PNG" -resize 128x128 /tmp/vreal.iconset/icon_128x128.png
convert "$PRIMARY_PNG" -resize 256x256 /tmp/vreal.iconset/icon_128x128@2x.png
convert "$PRIMARY_PNG" -resize 256x256 /tmp/vreal.iconset/icon_256x256.png
convert "$PRIMARY_PNG" -resize 512x512 /tmp/vreal.iconset/icon_256x256@2x.png
convert "$PRIMARY_PNG" -resize 512x512 /tmp/vreal.iconset/icon_512x512.png
convert "$PRIMARY_PNG" -resize 1024x1024 /tmp/vreal.iconset/icon_512x512@2x.png

# Create ICNS file
png2icns "./release/darwin/vReal.app/Contents/Resources/vreal_icon.icns" /tmp/vreal.iconset/*.png

echo "→ Creating legacy document icon..."
png2icns "./release/darwin/vReal.app/Contents/Resources/vReal_Legacy_Document_Icon.icns" /tmp/vreal.iconset/*.png

echo ""
echo "=================================================="
echo "Step 4: Creating Windows MSIX Assets"
echo "=================================================="

# Windows MSIX requires specific sizes
MSIX_ASSETS="./release/windows/msix/Assets"

echo "→ Generating MSIX store logos and tiles..."

# Square logos
convert "$PRIMARY_PNG" -resize 44x44 "$MSIX_ASSETS/Square44x44Logo.scale-100.png"
convert "$PRIMARY_PNG" -resize 55x55 "$MSIX_ASSETS/Square44x44Logo.scale-125.png"
convert "$PRIMARY_PNG" -resize 66x66 "$MSIX_ASSETS/Square44x44Logo.scale-150.png"
convert "$PRIMARY_PNG" -resize 88x88 "$MSIX_ASSETS/Square44x44Logo.scale-200.png"
convert "$PRIMARY_PNG" -resize 176x176 "$MSIX_ASSETS/Square44x44Logo.scale-400.png"

convert "$PRIMARY_PNG" -resize 71x71 "$MSIX_ASSETS/Square71x71Logo.scale-100.png"
convert "$PRIMARY_PNG" -resize 89x89 "$MSIX_ASSETS/Square71x71Logo.scale-125.png"
convert "$PRIMARY_PNG" -resize 107x107 "$MSIX_ASSETS/Square71x71Logo.scale-150.png"
convert "$PRIMARY_PNG" -resize 142x142 "$MSIX_ASSETS/Square71x71Logo.scale-200.png"
convert "$PRIMARY_PNG" -resize 284x284 "$MSIX_ASSETS/Square71x71Logo.scale-400.png"

convert "$PRIMARY_PNG" -resize 150x150 "$MSIX_ASSETS/Square150x150Logo.scale-100.png"
convert "$PRIMARY_PNG" -resize 188x188 "$MSIX_ASSETS/Square150x150Logo.scale-125.png"
convert "$PRIMARY_PNG" -resize 225x225 "$MSIX_ASSETS/Square150x150Logo.scale-150.png"
convert "$PRIMARY_PNG" -resize 300x300 "$MSIX_ASSETS/Square150x150Logo.scale-200.png"
convert "$PRIMARY_PNG" -resize 600x600 "$MSIX_ASSETS/Square150x150Logo.scale-400.png"

convert "$PRIMARY_PNG" -resize 310x310 "$MSIX_ASSETS/Square310x310Logo.scale-100.png"
convert "$PRIMARY_PNG" -resize 388x388 "$MSIX_ASSETS/Square310x310Logo.scale-125.png"
convert "$PRIMARY_PNG" -resize 465x465 "$MSIX_ASSETS/Square310x310Logo.scale-150.png"
convert "$PRIMARY_PNG" -resize 620x620 "$MSIX_ASSETS/Square310x310Logo.scale-200.png"
convert "$PRIMARY_PNG" -resize 1240x1240 "$MSIX_ASSETS/Square310x310Logo.scale-400.png"

# Wide logos
convert "$PRIMARY_PNG" -resize 310x150 -gravity center -extent 310x150 "$MSIX_ASSETS/Wide310x150Logo.scale-100.png"
convert "$PRIMARY_PNG" -resize 388x188 -gravity center -extent 388x188 "$MSIX_ASSETS/Wide310x150Logo.scale-125.png"
convert "$PRIMARY_PNG" -resize 465x225 -gravity center -extent 465x225 "$MSIX_ASSETS/Wide310x150Logo.scale-150.png"
convert "$PRIMARY_PNG" -resize 620x300 -gravity center -extent 620x300 "$MSIX_ASSETS/Wide310x150Logo.scale-200.png"
convert "$PRIMARY_PNG" -resize 1240x600 -gravity center -extent 1240x600 "$MSIX_ASSETS/Wide310x150Logo.scale-400.png"

# Store logos
convert "$PRIMARY_PNG" -resize 50x50 "$MSIX_ASSETS/StoreLogo.scale-100.png"
convert "$PRIMARY_PNG" -resize 63x63 "$MSIX_ASSETS/StoreLogo.scale-125.png"
convert "$PRIMARY_PNG" -resize 75x75 "$MSIX_ASSETS/StoreLogo.scale-150.png"
convert "$PRIMARY_PNG" -resize 100x100 "$MSIX_ASSETS/StoreLogo.scale-200.png"
convert "$PRIMARY_PNG" -resize 200x200 "$MSIX_ASSETS/StoreLogo.scale-400.png"

# Target size icons
convert "$PRIMARY_PNG" -resize 16x16 "$MSIX_ASSETS/Square44x44Logo.targetsize-16.png"
convert "$PRIMARY_PNG" -resize 24x24 "$MSIX_ASSETS/Square44x44Logo.targetsize-24.png"
convert "$PRIMARY_PNG" -resize 32x32 "$MSIX_ASSETS/Square44x44Logo.targetsize-32.png"
convert "$PRIMARY_PNG" -resize 48x48 "$MSIX_ASSETS/Square44x44Logo.targetsize-48.png"
convert "$PRIMARY_PNG" -resize 256x256 "$MSIX_ASSETS/Square44x44Logo.targetsize-256.png"

# Unplated variants
convert "$PRIMARY_PNG" -resize 16x16 "$MSIX_ASSETS/Square44x44Logo.altform-unplated_targetsize-16.png"
convert "$PRIMARY_PNG" -resize 32x32 "$MSIX_ASSETS/Square44x44Logo.altform-unplated_targetsize-32.png"
convert "$PRIMARY_PNG" -resize 48x48 "$MSIX_ASSETS/Square44x44Logo.altform-unplated_targetsize-48.png"
convert "$PRIMARY_PNG" -resize 256x256 "$MSIX_ASSETS/Square44x44Logo.altform-unplated_targetsize-256.png"

# Light unplated variants
convert "$PRIMARY_PNG" -resize 16x16 "$MSIX_ASSETS/Square44x44Logo.altform-lightunplated_targetsize-16.png"
convert "$PRIMARY_PNG" -resize 24x24 "$MSIX_ASSETS/Square44x44Logo.altform-lightunplated_targetsize-24.png"
convert "$PRIMARY_PNG" -resize 32x32 "$MSIX_ASSETS/Square44x44Logo.altform-lightunplated_targetsize-32.png"
convert "$PRIMARY_PNG" -resize 48x48 "$MSIX_ASSETS/Square44x44Logo.altform-lightunplated_targetsize-48.png"
convert "$PRIMARY_PNG" -resize 256x256 "$MSIX_ASSETS/Square44x44Logo.altform-lightunplated_targetsize-256.png"

# Contrast themes
for theme in contrast-black contrast-white; do
    mkdir -p "$MSIX_ASSETS/$theme"
    echo "  → Generating $theme variants..."
    
    # Copy all the same sizes for contrast themes
    cp "$MSIX_ASSETS/Square44x44Logo.scale-100.png" "$MSIX_ASSETS/$theme/"
    cp "$MSIX_ASSETS/Square44x44Logo.scale-125.png" "$MSIX_ASSETS/$theme/"
    cp "$MSIX_ASSETS/Square44x44Logo.scale-150.png" "$MSIX_ASSETS/$theme/"
    cp "$MSIX_ASSETS/Square44x44Logo.scale-200.png" "$MSIX_ASSETS/$theme/"
    cp "$MSIX_ASSETS/Square44x44Logo.scale-400.png" "$MSIX_ASSETS/$theme/"
    
    cp "$MSIX_ASSETS/Square71x71Logo.scale-"*.png "$MSIX_ASSETS/$theme/" 2>/dev/null || true
    cp "$MSIX_ASSETS/Square150x150Logo.scale-"*.png "$MSIX_ASSETS/$theme/" 2>/dev/null || true
    cp "$MSIX_ASSETS/Square310x310Logo.scale-"*.png "$MSIX_ASSETS/$theme/" 2>/dev/null || true
    cp "$MSIX_ASSETS/Wide310x150Logo.scale-"*.png "$MSIX_ASSETS/$theme/" 2>/dev/null || true
    cp "$MSIX_ASSETS/StoreLogo.scale-"*.png "$MSIX_ASSETS/$theme/" 2>/dev/null || true
    cp "$MSIX_ASSETS/Square44x44Logo.targetsize-"*.png "$MSIX_ASSETS/$theme/" 2>/dev/null || true
    cp "$MSIX_ASSETS/Square44x44Logo.altform-"*.png "$MSIX_ASSETS/$theme/" 2>/dev/null || true
done

echo ""
echo "=================================================="
echo "Step 5: Creating Favicon"
echo "=================================================="

echo "→ Generating favicon.png..."
convert "$PRIMARY_PNG" -resize 32x32 "./doc/python_api/static/favicon.png"

# Cleanup
rm -rf /tmp/vreal.iconset /tmp/vreal_symbolic.png

echo ""
echo "=================================================="
echo "✅ Logo Replacement Complete!"
echo "=================================================="
echo ""
echo "Summary of replaced files:"
echo "  • SVG logos: 4 files"
echo "  • Windows icons (.ico): 2 files"
echo "  • macOS icons (.icns): 2 files"
echo "  • Windows MSIX assets: 100+ files"
echo "  • Favicon: 1 file"
echo ""
echo "All vReal Engine logos and icons have been updated!"
echo "=================================================="
