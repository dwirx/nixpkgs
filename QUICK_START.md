# 🏠 ImmortalNix - Hades Personal NixOS Configuration

Konfigurasi NixOS personal dengan Home Manager yang sudah dioptimasi untuk kemudahan penggunaan.

## 🚀 Quick Start

### Pertama Kali Setup
```bash
# Clone repository
git clone <your-repo-url> ~/.config/nixpkgs
cd ~/.config/nixpkgs

# Install & setup (jika belum)
./install.sh

# Load Nix environment (untuk session saat ini)
source ./env.sh

# Rebuild konfigurasi
./hm-rebuild.sh
```

### Penggunaan Sehari-hari

**Setelah restart shell, Anda bisa langsung pakai:**

```bash
# Rebuild konfigurasi (cara termudah)
hms

# Update packages & rebuild
hmu

# Edit konfigurasi
nixedit

# Atau manual:
home-manager switch --flake ~/.config/nixpkgs#hades
```

## 📜 Helper Scripts

| Script | Fungsi |
|--------|--------|
| `./hm-rebuild.sh` | Rebuild Home Manager (utama) ⭐ |
| `./hm-rebuild.sh update` | Update flake & rebuild |
| `./env.sh` | Load Nix environment (source it) |
| `./install.sh` | Initial Nix installation |

**Tips:** File `update.sh`, `run.sh`, `up.sh` sudah dihapus dan diganti dengan `hm-rebuild.sh` yang lebih sederhana.

## ⚡ Aliases Otomatis

Setelah `hms`, alias berikut tersedia otomatis di Zsh/Fish:

### Nix Management
- `hm` → `home-manager`
- `hms` → Rebuild configuration
- `hmu` → Update & rebuild
- `nixconf` → Go to nixpkgs directory
- `nixedit` → Open nixpkgs in editor

### File Operations
- `ls` → `eza` (modern ls)
- `la` → `eza -a`
- `l` → `eza -alh`
- `ll` → `eza -al`
- `lt` → `eza --tree`

### Tools
- `cat` → `bat` (with syntax highlighting)
- `grep` → `rg` (ripgrep)
- `vim` → `nvim`
- `lg` → `lazygit`

## 🛠️ Development Tools

Edit [home/packages/dev-config.nix](home/packages/dev-config.nix) untuk mengaktifkan:

```nix
{
  enableNodeJS = true;   # Node.js 22 + npm + npx
  enableRust = false;    # Rust + cargo + rust-analyzer
  enableBun = false;     # Bun runtime (alternatif Node.js)
  enablePython = false;  # Python 3 + pip
  enableGo = false;      # Go compiler
}
```

Lalu jalankan:
```bash
./hm-rebuild.sh  # atau hms
```

### Tools Yang Tersedia:

**Selalu Aktif (System & CLI Tools):**
- Modern CLI: `bat`, `eza`, `fd`, `ripgrep`, `jq`, `fzf`, `zoxide`
- Git: `lazygit`
- System: `vim`, `btop`, `gdu`, `ranger`, `neofetch`
- Shell: `zsh`, `fish` (configured)

**Optional Development Tools (Edit dev-config.nix):**
- **Node.js**: nodejs_22, npm, npx
- **Rust**: cargo, rustc, rust-analyzer, clippy, rustfmt
- **Bun**: Fast all-in-one JavaScript runtime
- **Python**: python3, pip
- **Go**: Go compiler and tools

## 📦 DevShells

Untuk development environment per-project:

```bash
# List available shells
nix flake show

# Enter development shell
nix develop .#python
nix develop .#pnpm
nix develop .#go
nix develop .#zig
```

## 🔧 Troubleshooting

### Command Not Found
Jika command seperti `eza` atau `nix` tidak ditemukan:

```bash
# Reload shell
exec zsh  # atau exec fish

# Atau manual source
source ~/.config/nixpkgs/env.sh
```

### Rebuild Error
```bash
# Pastikan di directory yang benar
cd ~/.config/nixpkgs

# Add changes to git (required for flakes)
git add -A

# Rebuild
./hm-rebuild.sh
```

## 📂 Struktur Project

```
.
├── flake.nix              # Main flake configuration
├── devShells.nix          # Development shells
├── hm-rebuild.sh          # 🔧 Rebuild script
├── update.sh              # 🔄 Update script
├── env.sh                 # 🌟 Environment loader
├── home/
│   ├── home.nix           # Home Manager config
│   ├── packages/          # 📦 Package management
│   │   ├── default.nix    # Main packages import
│   │   ├── system.nix     # System tools
│   │   ├── cli-tools.nix  # Modern CLI tools
│   │   └── dev/           # Development tools
│   │       ├── nodejs.nix
│   │       ├── rust.nix
│   │       └── bun.nix
│   └── programs/          # Program configurations
│       ├── zsh.nix        # Zsh config + aliases
│       ├── fish.nix       # Fish config + aliases
│       ├── git.nix
│       └── ...
└── template/              # Project templates
    ├── rust/
    ├── ocaml/
    └── zig/
```

## 💡 Tips

1. **Gunakan `hms` untuk rebuild** - Paling mudah dan cepat
2. **Edit packages di `home/packages/default.nix`** - Uncomment yang dibutuhkan
3. **Gunakan devShells untuk project** - Lebih bersih dari install global
4. **Regular update** - Jalankan `hmu` seminggu sekali
5. **Check news** - Jalankan `home-manager news` setelah update

## 🌟 Features

✅ Modern CLI tools (bat, eza, fd, ripgrep, dll)  
✅ Smart shell (Zsh dengan oh-my-zsh)  
✅ Development environments (Node.js, Rust, Bun)  
✅ Project templates (Rust, OCaml, Zig)  
✅ Auto-completion & syntax highlighting  
✅ Git integration (lazygit)  
✅ One-command rebuild  

## 📚 Dokumentasi

- [Installation Guide](docs/INSTALLATION.md)
- [Configuration Guide](docs/CONFIGURATION.md)
- [Packages Guide](home/packages/README.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)
- [Changelog](docs/CHANGELOG.md)

---

Made with ❤️ by Hades
