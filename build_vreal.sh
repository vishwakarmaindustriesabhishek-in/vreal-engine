#!/bin/bash

# vReal Engine Build Script
# Copyright © 2025 Vishwakarma Industries

set -e

echo "=================================================="
echo "vReal Engine - Complete Build Script"
echo "=================================================="
echo ""

# Clean old build
echo "Cleaning old build..."
rm -rf build/

# Configure with minimal dependencies
echo "Configuring vReal Engine..."
cmake -S . -B build \
  -DCMAKE_BUILD_TYPE=Release \
  -DPYTHON_VERSION=3.12 \
  -DWITH_CYCLES_EMBREE=OFF \
  -DWITH_MATERIALX=OFF \
  -DWITH_OPENCOLORIO=OFF \
  -DWITH_FLUID=OFF \
  -DWITH_OPENCOLLADA=OFF \
  -DWITH_ALEMBIC=OFF

echo ""
echo "Configuration complete! Starting build..."
echo "This will take 30-90 minutes..."
echo ""

# Build
cmake --build build -j$(nproc)

echo ""
echo "=================================================="
echo "Build Complete!"
echo "=================================================="
echo ""
echo "Executable: build/bin/vreal"
echo ""
echo "To run vReal Engine:"
echo "  ./build/bin/vreal"
echo ""
echo "=================================================="
