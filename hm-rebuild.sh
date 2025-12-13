#!/bin/bash
# ═══════════════════════════════════════════════════════════
# 🔧 Home Manager Rebuild Script
# ═══════════════════════════════════════════════════════════
# Usage: ./hm-rebuild.sh [update]
# 
# Examples:
#   ./hm-rebuild.sh        # Rebuild only
#   ./hm-rebuild.sh update # Update flake & rebuild
# ═══════════════════════════════════════════════════════════

set -e  # Exit on error

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

# Ensure Nix is in PATH
export PATH="$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:$PATH"

# Check if we're in the right directory
if [ ! -f "flake.nix" ]; then
    echo -e "${RED}❌ Error: flake.nix not found!${NC}"
    echo -e "${YELLOW}Please run this script from nixpkgs directory${NC}"
    exit 1
fi

# Update if requested
if [ "$1" = "update" ]; then
    echo -e "${BLUE}🔄 Updating Nix Flake inputs...${NC}"
    nix flake update
    echo ""
fi

# Show dev tools status
echo -e "${BLUE}📦 Current Development Tools Configuration:${NC}"
if grep -q "enableNodeJS = true" home/packages/dev-config.nix; then
    echo -e "  ${GREEN}✓${NC} Node.js"
else
    echo -e "  ${YELLOW}○${NC} Node.js (disabled)"
fi

if grep -q "enableBun = true" home/packages/dev-config.nix; then
    echo -e "  ${GREEN}✓${NC} Bun"
else
    echo -e "  ${YELLOW}○${NC} Bun (disabled)"
fi

if grep -q "enableRust = true" home/packages/dev-config.nix; then
    echo -e "  ${GREEN}✓${NC} Rust"
else
    echo -e "  ${YELLOW}○${NC} Rust (disabled)"
fi

if grep -q "enablePython = true" home/packages/dev-config.nix; then
    echo -e "  ${GREEN}✓${NC} Python"
else
    echo -e "  ${YELLOW}○${NC} Python (disabled)"
fi

if grep -q "enableGo = true" home/packages/dev-config.nix; then
    echo -e "  ${GREEN}✓${NC} Go"
else
    echo -e "  ${YELLOW}○${NC} Go (disabled)"
fi

echo ""
echo -e "${GREEN}🚀 Rebuilding Home Manager Configuration...${NC}"

# Add changes to git (required for flake)
git add -A

# Run home-manager switch
nix run home-manager/release-25.05 -- switch --flake .#hades --impure

echo ""
echo -e "${GREEN}✅ Home Manager rebuild complete!${NC}"
echo -e "${YELLOW}💡 Tip: Run 'exec zsh' or restart your terminal to apply changes${NC}"
