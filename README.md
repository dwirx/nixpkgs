# 🏠 My Nix Home

[![FlakeHub](https://img.shields.io/endpoint?url=https://flakehub.com/f/dwirx/nixpkgs/badge)](https://flakehub.com/flake/dwirx/nixpkgs)

Konfigurasi Nix Flake untuk development environment dan home-manager.

## 📋 Daftar Isi

- [Quick Start](#-quick-start)
- [Instalasi Nix](#-instalasi-nix)
- [Development Shells](#-development-shells)
- [Home Manager](#-home-manager)
- [Direnv Integration](#-direnv-integration)
- [Penggunaan sebagai Flake](#-penggunaan-sebagai-flake)

---

## 🚀 Quick Start

**One-liner install:**
```bash
bash <(curl -L url.dwirz.my.id/nixpkgs)
```

---

## 📦 Instalasi Nix

### Cara Termudah (Recommended)

Menggunakan [Determinate Systems Installer](https://determinate.systems/posts/determinate-nix-installer):

```bash
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
```

> ✅ Installer ini otomatis mengaktifkan Flakes dan Nix Command

### Alternatif: Multi-user Installation

```bash
sh <(curl -L https://nixos.org/nix/install) --daemon
```

### Alternatif: Single-user Installation

```bash
sh <(curl -L https://nixos.org/nix/install) --no-daemon
```

### Aktifkan Flakes (jika pakai installer official)

```bash
echo 'experimental-features = nix-command flakes' >> ~/.config/nix/nix.conf
```

---

## 💻 Development Shells

Masuk ke environment development yang sudah dikonfigurasi:

### Tersedia Shells

| Shell | Command | Deskripsi |
|-------|---------|-----------|
| 🟡 **Bun** | `nix develop .#bun` | JavaScript runtime |
| 🐍 **Python** | `nix develop .#python` | Python 3 |
| 🔵 **Go** | `nix develop .#go` | Golang |
| 📦 **PNPM** | `nix develop .#pnpm` | Node.js 21 + PNPM |
| 🟢 **Node 20** | `nix develop .#node20` | Node.js 20 + Yarn |
| ⚡ **Zig** | `nix develop .#zig` | Zig language |

### Penggunaan Lokal

```bash
# Clone repo dulu
git clone https://github.com/dwirx/nixpkgs.git
cd nixpkgs

# Masuk ke shell
nix develop .#python
```

### Penggunaan Remote (Tanpa Clone)

```bash
nix develop github:dwirx/nixpkgs#python
nix develop github:dwirx/nixpkgs#bun
nix develop github:dwirx/nixpkgs#go
```

### Lihat Semua yang Tersedia

```bash
nix flake show
# atau remote
nix flake show github:dwirx/nixpkgs
```

---

## 🏡 Home Manager

Home Manager mengelola konfigurasi user environment (dotfiles, packages, programs).

### Apa yang Terinstall?

| Kategori | Tools |
|----------|-------|
| **Editor** | neovim, vim |
| **Language** | bun, nodejs, cargo |
| **CLI Tools** | bat, gdu, fzf, ripgrep, jq, lazygit |
| **File Manager** | ranger, trash-cli |
| **Shell** | zsh, fish, starship prompt |
| **Terminal** | tmux (dengan plugins) |
| **Utilities** | direnv, nix-direnv, neofetch, unzip |

### Cara Install Home Manager

**Step 1: Install dan Apply (Pertama Kali)**

```bash
# Clone repo
git clone https://github.com/dwirx/nixpkgs.git
cd nixpkgs

# Install sekaligus apply konfigurasi
nix run home-manager/master -- switch --flake .
```

**Step 2: Penggunaan Sehari-hari**

```bash
# Build dulu (test tanpa apply)
home-manager build --flake .

# Apply konfigurasi
home-manager switch --flake .
```

### Penggunaan Remote

```bash
# Tanpa clone repo
nix run home-manager/master -- switch --flake github:dwirx/nixpkgs
```

### Update Packages

```bash
# Update semua inputs
nix flake update

# Update spesifik input
nix flake lock --update-input nixpkgs
```

---

## 🔄 Direnv Integration

Direnv otomatis mengaktifkan environment saat masuk ke direktori project.

### Setup Direnv

Tambahkan ke shell config (`~/.bashrc` atau `~/.zshrc`):

```bash
eval "$(direnv hook bash)"  # untuk bash
eval "$(direnv hook zsh)"   # untuk zsh
```

### Penggunaan di Project

1. Buat file `.envrc` di root project:

```bash
# Untuk shell.nix
use nix

# Untuk flake.nix
use flake
```

2. Izinkan direnv:

```bash
direnv allow
```

3. Sekarang setiap masuk direktori, environment otomatis aktif! 🎉

---

## 📚 Penggunaan sebagai Flake

Gunakan nixpkgs ini di flake project Anda:

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    dwirx-nixpkgs.url = "github:dwirx/nixpkgs";
    # atau dari FlakeHub
    # dwirx-nixpkgs.url = "https://flakehub.com/f/dwirx/nixpkgs/*.tar.gz";
  };

  outputs = { self, nixpkgs, dwirx-nixpkgs }: {
    # Use in your outputs
  };
}
```

---

## 📁 Struktur Project

```
.
├── flake.nix           # Main flake configuration
├── devShells.nix       # Development shells (python, go, bun, etc)
├── home/
│   ├── home.nix        # Home Manager main config
│   ├── config.nix      # Additional configs
│   ├── shell.nix       # Shell configurations  
│   ├── zsh.nix         # ZSH specific config
│   ├── git.nix         # Git configuration
│   └── btop.nix        # Btop configuration
└── template/           # Project templates
    ├── ocaml/
    ├── rust/
    └── zig/
```

---

## 🆘 Troubleshooting

### Nix sudah terinstall tapi tidak berfungsi

```bash
# Uninstall dulu
/nix/nix-installer uninstall

# Install ulang
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
```

### Home Manager conflict

```bash
# Jalankan script fix
bash fix_home_manager_conflict.sh
```

### Cek versi Nix

```bash
nix --version
```

---

## 📝 License

MIT
