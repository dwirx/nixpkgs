# 📚 Dokumentasi Nixpkgs Home Manager

> Konfigurasi Nix Home Manager modern dengan support Nixpkgs 25.05

## 📖 Daftar Isi

- [Quick Start](#-quick-start)
- [Instalasi Lengkap](./INSTALLATION.md)
- [Konfigurasi](./CONFIGURATION.md)
- [Packages & Tools](./PACKAGES.md)
- [Troubleshooting](./TROUBLESHOOTING.md)
- [Changelog](./CHANGELOG.md)

---

## 🚀 Quick Start

### Instalasi One-Liner

```bash
bash <(curl -L url.dwirz.my.id/nixpkgs)
```

### Instalasi Manual

```bash
# 1. Install Nix (jika belum)
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install

# 2. Clone repository
git clone https://github.com/dwirx/nixpkgs.git ~/.config/nixpkgs
cd ~/.config/nixpkgs

# 3. Apply konfigurasi
nix run github:nix-community/home-manager/release-25.05 -- switch --flake .#hades
```

---

## 🌟 Fitur Utama

### ✅ Multi-Channel Nixpkgs
- **nixpkgs-master**: Bleeding edge (latest commits)
- **nixpkgs-unstable**: Rolling release
- **nixpkgs-stable**: Release 25.05 (stable)

### ✅ Modern CLI Tools
- `eza` - Modern replacement untuk `ls`
- `bat` - Modern replacement untuk `cat`
- `ripgrep` - Super fast grep
- `fd` - Modern replacement untuk `find`
- `zoxide` - Smart `cd` command
- `fzf` - Fuzzy finder
- `lazygit` - Git TUI yang cantik

### ✅ Development Shells
Pre-configured shells untuk berbagai bahasa:
- Python 3
- Bun (JavaScript runtime)
- Node.js 20 & 22
- Go
- Zig
- PNPM
- Yarn

### ✅ Shell Configuration
- **ZSH** dengan Oh-My-Zsh
- **Fish** shell
- **Starship** prompt
- **Tmux** dengan custom config
- **Btop** system monitor

---

## 📦 Yang Terinstal

### Development Tools
- bun, nodejs, cargo
- git, gh (GitHub CLI)
- neovim, vim

### Modern CLI Tools
- bat, eza, fd, ripgrep, jq, fzf, zoxide, lazygit

### System Tools
- btop (htop replacement)
- gdu (disk usage analyzer)
- ranger (file manager)
- trash-cli (safe rm)

### Shell & Terminal
- zsh + oh-my-zsh
- fish
- starship (prompt)
- tmux
- direnv + nix-direnv

---

## 🔧 Konfigurasi

### Home Manager
- **State Version**: 25.05
- **Config Location**: `~/.config/nixpkgs/`
- **Home Directory**: Auto-detect dari `config.home.username`

### Flake Inputs
```nix
nixpkgs-master   → github:NixOS/nixpkgs/master
nixpkgs-stable   → github:NixOS/nixpkgs/release-25.05
nixpkgs-unstable → github:NixOS/nixpkgs/nixpkgs-unstable
home-manager     → github:nix-community/home-manager/release-25.05
```

---

## 📝 Penggunaan Sehari-hari

### Update System
```bash
# Update flake inputs
nix flake update

# Apply changes
nix run github:nix-community/home-manager/release-25.05 -- switch --flake .#hades
```

### Development Shells
```bash
# Masuk ke Python shell
nix develop .#python

# Masuk ke Bun shell
nix develop .#bun

# Masuk ke Node.js 22 + PNPM
nix develop .#pnpm
```

### Git Operations (dengan alias)
```bash
# Status
git st

# Add all & commit
git cma "commit message"

# Add, commit, push
git acp "commit message"

# View history
git hist
git histg  # with graph
```

### File Operations
```bash
# List files (dengan eza)
ls          # basic
la          # all files
l           # long format with all
ll          # long format
lt          # tree view
lta         # tree view all

# View files (dengan bat)
cat file.txt  # dengan syntax highlighting

# Search (dengan ripgrep)
grep "pattern" files

# Find (dengan fd)
fd filename

# Jump to directory (dengan zoxide)
z project-name
```

---

## 🎯 Best Practices

### 1. Selalu Commit Perubahan
```bash
git add .
git commit -m "Update configuration"
```

### 2. Test Sebelum Apply
```bash
# Build tanpa activate
nix run github:nix-community/home-manager/release-25.05 -- build --flake .#hades
```

### 3. Backup Konfigurasi
```bash
# Konfigurasi ada di Git, jadi bisa restore kapan saja
git log
git checkout <commit-hash>
```

### 4. Update Berkala
```bash
# Update seminggu sekali
nix flake update
nix run github:nix-community/home-manager/release-25.05 -- switch --flake .#hades
```

---

## 🔗 Link Penting

- [Dokumentasi Instalasi](./INSTALLATION.md)
- [Konfigurasi Detail](./CONFIGURATION.md)
- [Daftar Packages](./PACKAGES.md)
- [Troubleshooting](./TROUBLESHOOTING.md)
- [Changelog](./CHANGELOG.md)

- [NixOS Manual](https://nixos.org/manual/nixos/stable/)
- [Home Manager Manual](https://nix-community.github.io/home-manager/)
- [Nixpkgs Manual](https://nixos.org/manual/nixpkgs/stable/)

---

## 🤝 Kontribusi

Jika menemukan bug atau ada saran improvement:
1. Buat issue di GitHub
2. Fork dan buat PR
3. Diskusi di Discussions

---

## 📄 Lisensi

MIT License - Bebas digunakan dan dimodifikasi
