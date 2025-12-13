# 📋 Changelog

> History perubahan dan update konfigurasi

## [2.0.0] - 2025-12-13

### 🎉 Major Update - Home Manager 25.05

#### ✨ Added
- **Multi-channel Nixpkgs support**
  - `nixpkgs-master`: Bleeding edge packages
  - `nixpkgs-stable`: Release 25.05
  - `nixpkgs-unstable`: Rolling release
  - Default follows unstable

- **Modern CLI Tools**
  - `eza`: Modern replacement untuk `ls` (replaces `lsd`)
  - `fd`: Fast alternative to `find`
  - `zoxide`: Smart `cd` command yang remember frequently used directories

- **Home Manager Features**
  - Auto-detect home directory: `/home/${config.home.username}`
  - Disable version mismatch warning: `enableNixpkgsReleaseCheck = false`

- **Documentation**
  - Comprehensive docs di `docs/` folder
  - Installation guide
  - Configuration guide
  - Packages reference
  - Troubleshooting guide
  - Changelog

#### 🔄 Changed
- **Home Manager**: Updated to `release-25.05`
  - Supports `stateVersion = "25.05"`
  - Better stability dan bug fixes

- **ZSH Configuration**
  - `enableAutosuggestions` → `autosuggestion.enable`
  - `initExtraFirst` → `initContent` with `lib.mkBefore`
  - Aliases updated untuk modern tools:
    - `ls` → `eza` (force with mkForce)
    - `la` → `eza -a`
    - `l` → `eza -alh`
    - `ll` → `eza -al`
    - `lt` → `eza --tree`
    - `lta` → `eza -a --tree`

- **Tools Configuration**
  - `lsd.enable` → `eza.enable`
  - Better integration dengan shell aliases

- **Node.js in devShells**
  - PNPM shell: `nodejs_21` → `nodejs_22`
  - Up-to-date dengan LTS terbaru

#### 🐛 Fixed
- **GPG/Pinentry Issue**
  - Added `gpg.nix` to disable deprecated pinentry
  - Prevents "pinentry has been removed" error

- **Conflict Resolution**
  - Shell aliases conflict between lsd and eza
  - Used `lib.mkForce` untuk resolve conflicts

- **State Version Compatibility**
  - Fixed compatibility dengan Home Manager 25.05
  - Proper version string support

#### 📝 Documentation
- `docs/README.md`: Overview dan quick start
- `docs/INSTALLATION.md`: Detailed installation guide
- `docs/CONFIGURATION.md`: Configuration reference
- `docs/PACKAGES.md`: Complete package list
- `docs/TROUBLESHOOTING.md`: Common issues and solutions
- `docs/CHANGELOG.md`: This file

---

## [1.5.0] - Previous Version

### Features
- Basic Home Manager configuration
- ZSH with Oh-My-Zsh
- Git configuration dengan aliases
- Tmux with plugins
- Btop system monitor
- Development shells (Python, Bun, Go, Node, Zig)
- Direnv + nix-direnv
- Basic CLI tools

### Configuration
- `nixpkgs.url`: `github:nixos/nixpkgs?ref=nixos-unstable`
- `home-manager.url`: `github:nix-community/home-manager`
- `stateVersion`: `23.11` atau `24.05`
- Using `lsd` instead of `eza`
- Traditional ZSH options

---

## Migration Guide (1.5.0 → 2.0.0)

### Breaking Changes

#### 1. Home Manager Version
**Before:**
```nix
home-manager.url = "github:nix-community/home-manager";
```

**After:**
```nix
home-manager = {
  url = "github:nix-community/home-manager/release-25.05";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

#### 2. State Version
**Before:**
```nix
stateVersion = "24.05";
```

**After:**
```nix
stateVersion = "25.05";
```

#### 3. ZSH Configuration
**Before:**
```nix
programs.zsh = {
  enableAutosuggestions = true;
  initExtraFirst = ''
    # config here
  '';
};
```

**After:**
```nix
{ lib, ... }: {
  programs.zsh = {
    autosuggestion.enable = true;
    initContent = lib.mkBefore ''
      # config here
    '';
  };
}
```

#### 4. CLI Tools
**Before:**
```nix
programs.lsd.enable = true;
shellAliases.ls = "lsd";
```

**After:**
```nix
{ lib, ... }: {
  programs.eza.enable = true;
  shellAliases.ls = lib.mkForce "eza";
}
```

### Migration Steps

1. **Backup current config**
   ```bash
   cd ~/.config/nixpkgs
   git add .
   git commit -m "Backup before 2.0 migration"
   ```

2. **Update flake.nix**
   - Add multi-channel nixpkgs
   - Update home-manager to release-25.05
   - Add inputs to outputs

3. **Update home.nix**
   - Change stateVersion to "25.05"
   - Add enableNixpkgsReleaseCheck = false
   - Use auto home directory

4. **Update zsh.nix**
   - Add `lib` to function parameters
   - Change enableAutosuggestions → autosuggestion.enable
   - Change initExtraFirst → initContent with mkBefore
   - Update aliases dengan mkForce

5. **Update tools.nix**
   - Change lsd.enable → eza.enable

6. **Add gpg.nix**
   - Create new file to disable GPG

7. **Update packages.nix**
   - Add modern CLI tools (eza, fd, zoxide)
   - Add btop if not exists
   - Reorganize with better comments

8. **Apply changes**
   ```bash
   nix flake update
   nix run github:nix-community/home-manager/release-25.05 -- switch --flake .#hades
   ```

---

## Version History

| Version | Date | Home Manager | State Version | Major Changes |
|---------|------|--------------|---------------|---------------|
| 2.0.0 | 2025-12-13 | 25.05 | 25.05 | Multi-channel, modern CLI tools, comprehensive docs |
| 1.5.0 | 2024-xx-xx | master | 24.05 | Basic setup, development shells |
| 1.0.0 | 2023-xx-xx | master | 23.11 | Initial release |

---

## Roadmap

### Planned for 2.1.0
- [ ] Add more development shells (Rust, OCaml)
- [ ] Custom themes untuk btop, tmux
- [ ] Neovim configuration dengan plugins
- [ ] Alacritty/Kitty terminal config
- [ ] Hyprland/i3 window manager support (optional)

### Planned for 3.0.0
- [ ] Full NixOS integration (optional)
- [ ] Secrets management dengan sops-nix
- [ ] Multi-machine support
- [ ] Custom overlays
- [ ] More comprehensive test suite

---

## Credits

- **NixOS Team**: Untuk Nix dan Nixpkgs
- **Home Manager Team**: Untuk Home Manager
- **Community**: Untuk tools dan inspirasi
- **Contributors**: Semua yang berkontribusi

---

## Links

- **Repository**: https://github.com/dwirx/nixpkgs
- **FlakeHub**: https://flakehub.com/flake/dwirx/nixpkgs
- **Documentation**: `docs/README.md`
- **Issues**: https://github.com/dwirx/nixpkgs/issues

---

**Note**: Versi semantic (SemVer):
- MAJOR: Breaking changes
- MINOR: New features, backward compatible
- PATCH: Bug fixes, backward compatible

Last updated: 2025-12-13
