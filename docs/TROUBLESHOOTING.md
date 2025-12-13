# 🐛 Troubleshooting Guide

> Solusi untuk masalah umum yang mungkin terjadi

## 📋 Daftar Isi

- [Nix Installation Issues](#nix-installation-issues)
- [Home Manager Issues](#home-manager-issues)
- [Package Issues](#package-issues)
- [Configuration Issues](#configuration-issues)
- [Shell Issues](#shell-issues)
- [Development Shell Issues](#development-shell-issues)
- [Performance Issues](#performance-issues)
- [Cleanup & Maintenance](#cleanup--maintenance)

---

## 🔧 Nix Installation Issues

### Issue: "nix: command not found"

**Penyebab**: Nix binary tidak ada di PATH

**Solusi 1**: Source nix profile
```bash
source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
```

**Solusi 2**: Tambahkan ke shell config
```bash
# Untuk bash
echo 'source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' >> ~/.bashrc
source ~/.bashrc

# Untuk zsh
echo 'source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' >> ~/.zshrc
source ~/.zshrc
```

**Solusi 3**: Restart terminal atau logout/login

---

### Issue: "experimental-features" error

**Error message**:
```
error: experimental Nix feature 'nix-command' is disabled
```

**Solusi**:
```bash
# Create nix config directory
mkdir -p ~/.config/nix

# Enable experimental features
echo 'experimental-features = nix-command flakes' >> ~/.config/nix/nix.conf

# Atau untuk system-wide (butuh sudo)
echo 'experimental-features = nix-command flakes' | sudo tee -a /etc/nix/nix.conf
```

---

### Issue: Permission denied saat install

**Penyebab**: User tidak punya permission untuk /nix

**Solusi 1**: Multi-user installation (recommended)
```bash
sh <(curl -L https://nixos.org/nix/install) --daemon
```

**Solusi 2**: Single-user installation
```bash
sh <(curl -L https://nixos.org/nix/install) --no-daemon
```

**Solusi 3**: Fix ownership
```bash
sudo chown -R $USER /nix
```

---

### Issue: Nix daemon not running

**Error**: "error: cannot connect to daemon"

**Solusi**:
```bash
# Start daemon
sudo systemctl start nix-daemon

# Enable at boot
sudo systemctl enable nix-daemon

# Check status
sudo systemctl status nix-daemon
```

---

## 🏠 Home Manager Issues

### Issue: "stateVersion not supported"

**Error**: 
```
error: A definition for option `home.stateVersion' is not of type 
`one of "18.09", "19.03", ..., "24.05"'. Definition values:
- In `home/home.nix': "25.05"
```

**Penyebab**: Home Manager version tidak support stateVersion 25.05

**Solusi**: Update home-manager ke release-25.05
```bash
# Edit flake.nix
# Change:
home-manager.url = "github:nix-community/home-manager";
# To:
home-manager.url = "github:nix-community/home-manager/release-25.05";

# Update lock
nix flake lock --update-input home-manager

# Apply
nix run github:nix-community/home-manager/release-25.05 -- switch --flake .#hades
```

---

### Issue: Conflicting definitions

**Error**:
```
error: The option `programs.zsh.shellAliases.la' has conflicting definition values
```

**Penyebab**: Multiple modules mendefinisikan option yang sama

**Solusi**: Gunakan `lib.mkForce`
```nix
{ lib, ... }: {
  programs.zsh.shellAliases = {
    la = lib.mkForce "eza -a";  # Force this value
  };
}
```

**Priority levels**:
- `lib.mkForce`: Highest priority (1000)
- Normal: Default priority (100)
- `lib.mkDefault`: Lowest priority (1500)

---

### Issue: "File exists" during activation

**Error**: "Existing file ... is in the way"

**Penyebab**: File sudah ada dan tidak dimanage oleh Home Manager

**Solusi 1**: Backup dan hapus file
```bash
# Backup
mv ~/.zshrc ~/.zshrc.bak
mv ~/.bashrc ~/.bashrc.bak

# Apply
nix run github:nix-community/home-manager/release-25.05 -- switch --flake .#hades
```

**Solusi 2**: Gunakan script fix
```bash
bash fix_home_manager_conflict.sh
```

---

### Issue: "evaluation warning: fold has been deprecated"

**Warning**: Tidak berbahaya, hanya warning

**Penjelasan**: Nixpkgs menggunakan `fold` yang deprecated

**Solusi**: Ignore warning (akan fix di Nixpkgs upstream)

---

### Issue: "pinentry has been removed"

**Error**: 
```
error: 'pinentry' has been removed. Pick an appropriate variant 
like 'pinentry-curses' or 'pinentry-gnome3'
```

**Penyebab**: GPG module menggunakan deprecated package

**Solusi**: Sudah di-fix di `home/programs/gpg.nix`
```nix
{ pkgs, ... }: {
  services.gpg-agent.enable = false;
  programs.gpg.enable = false;
}
```

---

## 📦 Package Issues

### Issue: Package not found

**Error**: "error: attribute 'packagename' missing"

**Solusi 1**: Search correct package name
```bash
nix search nixpkgs packagename
```

**Solusi 2**: Check attribute path
```bash
# Wrong
home.packages = [ pkgs.nodejs ];

# Correct (jika multiple versions)
home.packages = [ pkgs.nodejs_22 ];
```

---

### Issue: Package build failed

**Error**: "builder for ... failed with exit code"

**Solusi 1**: Update flake
```bash
nix flake update
```

**Solusi 2**: Use different nixpkgs channel
```nix
# Use stable instead of unstable
{ pkgs, pkgs-stable, ... }: {
  home.packages = [
    pkgs-stable.packagename  # from stable
  ];
}
```

**Solusi 3**: Clear cache
```bash
nix-collect-garbage -d
nix-store --verify --check-contents
```

---

### Issue: Incompatible package version

**Penyebab**: Package version conflict

**Solusi**: Pin specific version
```nix
# In flake.nix inputs
nixpkgs.url = "github:nixos/nixpkgs/COMMIT_HASH";
```

---

## ⚙️ Configuration Issues

### Issue: Syntax error in .nix file

**Error**: "error: syntax error, unexpected ..."

**Solusi**: Check nix syntax
```bash
# Validate syntax
nix-instantiate --parse file.nix

# Common mistakes:
# - Missing semicolon ;
# - Unclosed brackets { } [ ]
# - Missing quotes " "
# - Wrong indentation in strings '' ''
```

---

### Issue: Module not found

**Error**: "error: cannot find module"

**Solusi**: Check import path
```nix
# Wrong
imports = [ ./programs ];  # jika programs.nix

# Correct
imports = [ ./programs.nix ];
# atau
imports = [ ./programs/default.nix ];
```

---

### Issue: Circular dependency

**Error**: "infinite recursion encountered"

**Penyebab**: Module import loop

**Solusi**: Restructure imports
```nix
# Don't do this:
# a.nix imports b.nix
# b.nix imports a.nix

# Fix: Extract common to c.nix
```

---

## 🐚 Shell Issues

### Issue: Aliases not working

**Penyebab**: Shell not sourced atau wrong shell

**Solusi 1**: Reload shell config
```bash
# ZSH
source ~/.zshrc

# Bash
source ~/.bashrc

# Atau restart terminal
```

**Solusi 2**: Check active shell
```bash
echo $SHELL
# Should be: /nix/store/.../bin/zsh

# Change default shell
chsh -s $(which zsh)
```

---

### Issue: ZSH plugins not loading

**Penyebab**: Oh-My-Zsh not configured properly

**Solusi**: Check config
```nix
programs.zsh = {
  enable = true;
  oh-my-zsh = {
    enable = true;  # Must be true
    plugins = [ "git" "sudo" ];
  };
};
```

---

### Issue: Starship prompt not showing

**Solusi**:
```bash
# Check starship installed
which starship

# Check integration enabled
cat ~/.zshrc | grep starship

# Manual test
starship init zsh
```

---

## 🔨 Development Shell Issues

### Issue: "nix develop" fails

**Error**: "error: flake ... does not provide ..."

**Solusi**: Check devShell name
```bash
# List available shells
nix flake show

# Use correct name
nix develop .#python  # not .#Python
```

---

### Issue: Package not available in shell

**Penyebab**: Not included in buildInputs

**Solusi**: Add to devShells.nix
```nix
python = pkgs.mkShell {
  buildInputs = with pkgs; [
    python3
    python3Packages.pip  # Add this
  ];
};
```

---

### Issue: Shell environment not loading

**Solusi**: Check direnv
```bash
# Check .envrc exists
cat .envrc

# Should contain
use flake

# Re-allow
direnv allow
```

---

## 🚀 Performance Issues

### Issue: Slow activation

**Penyebab**: Too many packages atau slow network

**Solusi 1**: Use binary cache
```bash
# Add to ~/.config/nix/nix.conf
substituters = https://cache.nixos.org https://nix-community.cachix.org
trusted-public-keys = cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY= nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=
```

**Solusi 2**: Parallel builds
```bash
# Add to nix.conf
max-jobs = auto
cores = 0
```

---

### Issue: High disk usage

**Penyebab**: Banyak old generations

**Solusi**: Cleanup
```bash
# List generations
home-manager generations

# Delete old generations
home-manager expire-generations "-7 days"

# Collect garbage
nix-collect-garbage -d

# Or aggressive cleanup
nix-collect-garbage --delete-older-than 7d
```

---

### Issue: Nix store too large

**Solusi**:
```bash
# Check size
du -sh /nix/store

# Optimize store
nix-store --optimise

# This can save several GB
```

---

## 🧹 Cleanup & Maintenance

### Regular Cleanup

```bash
# Weekly cleanup script
#!/bin/bash

# Update
nix flake update

# Remove old generations (keep last 7 days)
home-manager expire-generations "-7 days"

# Collect garbage
nix-collect-garbage -d

# Optimize store
nix-store --optimise

# Verify store
nix-store --verify --check-contents
```

---

### Complete Reset

**Warning**: This will remove ALL Nix data!

```bash
# Stop daemon
sudo systemctl stop nix-daemon

# Remove nix
sudo rm -rf /nix
sudo rm -rf /etc/nix
rm -rf ~/.nix-profile
rm -rf ~/.nix-defexpr
rm -rf ~/.nix-channels
rm -rf ~/.config/nix

# Remove from shell config
# Edit ~/.bashrc, ~/.zshrc
# Remove lines containing /nix

# Reinstall
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
```

---

## 🔍 Debug Tools

### Enable Verbose Output

```bash
# Nix commands
nix --verbose develop .#python
nix --show-trace build .

# Home Manager
home-manager -v switch --flake .#hades
```

---

### Check Logs

```bash
# Nix daemon logs
journalctl -u nix-daemon

# Last build log
nix log /nix/store/...
```

---

### Validate Configuration

```bash
# Check syntax
nix-instantiate --parse flake.nix

# Dry run
home-manager build --flake .#hades

# Evaluate specific option
nix eval .#homeConfigurations.hades.config.home.packages
```

---

## 📞 Get Help

### Community Resources

- **NixOS Discourse**: https://discourse.nixos.org/
- **NixOS Reddit**: https://reddit.com/r/NixOS
- **GitHub Issues**: https://github.com/nix-community/home-manager/issues
- **NixOS Wiki**: https://nixos.wiki/

### Search Existing Issues

```bash
# Search nixpkgs issues
https://github.com/NixOS/nixpkgs/issues

# Search home-manager issues
https://github.com/nix-community/home-manager/issues
```

---

## 🎯 Quick Fixes Checklist

- [ ] Reload shell config
- [ ] Update flake lock
- [ ] Clear nix cache
- [ ] Check file permissions
- [ ] Verify nix daemon running
- [ ] Check internet connection
- [ ] Read error message carefully
- [ ] Search error in Google/GitHub
- [ ] Check documentation
- [ ] Ask in community

---

**Masih ada masalah?** Buat issue di GitHub dengan:
1. Error message lengkap
2. Output `nix --version`
3. Output `home-manager --version`
4. Konfigurasi yang bermasalah
5. Steps to reproduce
