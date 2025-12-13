#!/bin/bash

# ═══════════════════════════════════════════════════════════
# 🚀 ImmortalNix Installation Script
# ═══════════════════════════════════════════════════════════

set -e  # Exit on error

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}🏛️  ImmortalNix - Hades Configuration Installer${NC}"
echo -e "${BLUE}═══════════════════════════════════════════════════════════${NC}"
echo ""

nix_installation_done=false

# Check if Nix is already installed
if command -v nix-env &>/dev/null; then
    echo -e "${GREEN}✓${NC} Nix is already installed. Skipping installation."
else
    echo -e "${BLUE}📦 Installing Nix using Determinate Systems installer...${NC}"
    echo -e "${YELLOW}This is the recommended installer with Flakes pre-enabled.${NC}"
    echo ""
    
    # Install Nix using Determinate Systems installer
    curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
    
    nix_installation_done=true
    echo -e "${GREEN}✓${NC} Nix installed successfully!"
fi

# Determinate Systems installer already enables flakes, so no need to check
# But we'll verify just in case
if command -v nix &>/dev/null && nix --version | grep -q "nix"; then
    echo -e "${GREEN}✓${NC} Nix command is available with Flakes support."
else
    echo -e "${YELLOW}⚠${NC}  Enabling experimental features manually..."
    mkdir -p ~/.config/nix
    echo 'experimental-features = nix-command flakes' >> ~/.config/nix/nix.conf
fi

# Add home-manager channel if not already added
if nix-channel --list | grep -q 'home-manager'; then
    echo "Home-manager channel already added."
else
    # Add home-manager channel
    nix-channel --add https://github.com/nix-community/home-manager/archive/master.tar.gz home-manager
    nix_installation_done=true
fi

# Update channels
nix-channel --update

# Check if nixpkgs repository already exists
nixpkgs_dir="$HOME/.config/nixpkgs"
if [ -d "$nixpkgs_dir" ]; then
    echo "nixpkgs repository already exists in $nixpkgs_dir. Skipping clone."
else
    echo "Choose how you want to clone the nixpkgs repository:"
    echo "1. Clone using HTTPS"
    echo "2. Clone using SSH"
    read -rp "Enter your choice: " clone_option

    case $clone_option in
        1)
            echo "Cloning nixpkgs repository using HTTPS..."
            git clone https://github.com/dwirx/nixpkgs.git "$nixpkgs_dir"
            ;;
        2)
            echo "Cloning nixpkgs repository using SSH..."
            git clone git@github.com:dwirx/nixpkgs.git "$nixpkgs_dir"
            ;;
        *)
            echo "Invalid option. Cloning using HTTPS by default."
            echo "Cloning nixpkgs repository using HTTPS..."
            git clone https://github.com/dwirx/nixpkgs.git "$nixpkgs_dir"
            ;;
    esac
fi

# Install home-manager if Nix installation was done or home-manager is not installed
if [ "$nix_installation_done" = true ] || ! command -v home-manager &>/dev/null; then
    nix-shell '<home-manager>' -A install
    echo "Installation completed. Restarting shell..."
    exec bash
else
    echo "No new installation performed. Skipping shell restart."
fi

