#!/bin/bash

# Quick setup script untuk environment Nix
# Jalankan: source ./env.sh

# Ensure Nix is in PATH
export PATH="$HOME/.nix-profile/bin:/nix/var/nix/profiles/default/bin:$PATH"

# Source Nix profile
if [ -e "$HOME/.nix-profile/etc/profile.d/nix.sh" ]; then
    source "$HOME/.nix-profile/etc/profile.d/nix.sh"
fi

if [ -e "/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh" ]; then
    source "/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh"
fi

# Helpful aliases
alias hm='home-manager'
alias hms='home-manager switch --flake .#hades --impure'
alias hmu='nix flake update && home-manager switch --flake .#hades --impure'

echo "✅ Nix environment loaded!"
echo "💡 Quick commands:"
echo "   hm  - home-manager command"
echo "   hms - home-manager switch (rebuild)"
echo "   hmu - update & rebuild"
