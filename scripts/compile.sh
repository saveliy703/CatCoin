#!/bin/bash
# CatCoin - Compilation Script

set -e

echo "========================================"
echo "  🔨 CATCOIN COMPILATION"
echo "========================================"
echo ""

if [ ! -d "$HOME/catcoin" ]; then
    echo "Error: ~/catcoin not found!"
    echo "Run first: bash scripts/catcoin-install.sh"
    exit 1
fi

cd ~/catcoin

if [ -d "build" ]; then
    echo "Cleaning old build..."
    rm -rf build
fi

mkdir -p build
cd build

echo "Configuring CMake..."
cmake \
    -D BUILD_TESTS=OFF \
    -D ARCH="x86-64" \
    -D CMAKE_BUILD_TYPE=Release \
    ..

echo ""
echo "Compiling (20-40 minutes)..."
make -j$(nproc)

echo ""
echo "========================================"
echo "  ✅ COMPILATION COMPLETE!"
echo "========================================"
echo ""
echo "Files created:"
echo "  ~/catcoin/build/bin/catcoind"
echo "  ~/catcoin/build/bin/catcoin-wallet-cli"
echo "  ~/catcoin/build/bin/catcoin-wallet-rpc"
echo ""
echo "Next: bash scripts/start-node.sh"