#!/bin/bash
# CatCoin - Installation Script

set -e

echo "========================================"
echo "  🐱 CATCOIN INSTALLATION"
echo "========================================"
echo ""

echo "Updating system..."
sudo apt update && sudo apt upgrade -y

echo ""
echo "Installing dependencies..."
sudo apt install -y \
    build-essential \
    cmake \
    pkg-config \
    libboost-all-dev \
    libssl-dev \
    libzmq3-dev \
    libunbound-dev \
    libsodium-dev \
    libunwind8-dev \
    liblzma-dev \
    libreadline6-dev \
    libldns-dev \
    libexpat1-dev \
    libgtest-dev \
    doxygen \
    graphviz \
    libpgm-dev \
    libudev-dev \
    git \
    python3

echo ""
echo "Cloning Monero base..."
cd ~

if [ -d "catcoin" ]; then
    echo "Folder ~/catcoin exists. Delete? (y/n)"
    read -r response
    if [[ "$response" == "y" ]]; then
        rm -rf catcoin
    else
        echo "Cancelled"
        exit 1
    fi
fi

git clone --recursive https://github.com/monero-project/monero.git catcoin
cd catcoin

echo ""
echo "========================================"
echo "  ✅ INSTALLATION COMPLETE!"
echo "========================================"
echo ""
echo "Project: ~/catcoin"
echo ""
echo "Next steps:"
echo "  1. Modify code (see config/catcoin-config.txt)"
echo "  2. python3 scripts/genesis-block.py"
echo "  3. bash scripts/compile.sh"