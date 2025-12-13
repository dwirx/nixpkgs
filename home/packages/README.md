# 📦 Packages Configuration

Struktur modular untuk mengelola packages di NixOS/Home Manager.

## 📁 Struktur

```
packages/
├── default.nix      # Main import file (auto-load berdasarkan config)
├── dev-config.nix   # 🎯 EDIT FILE INI untuk pilih dev tools
├── system.nix       # System tools (vim, btop, ranger, dll)
├── cli-tools.nix    # Modern CLI tools (bat, eza, fd, ripgrep, dll)
├── shell-utils.nix  # Shell utilities (zsh plugins)
└── dev/             # Development tools (optional)
    ├── nodejs.nix   # Node.js development
    ├── rust.nix     # Rust development  
    ├── bun.nix      # Bun runtime
    ├── python.nix   # Python development
    └── go.nix       # Go development
```

## 🚀 Cara Mengaktifkan Development Tools

**MUDAH!** Edit file `dev-config.nix` dan set `true` untuk yang Anda butuhkan:

### Contoh: Aktifkan Node.js
```nix
{
  enableNodeJS = true;   # ← Set ke true
  enableRust = false;
  enableBun = false;
  enablePython = false;
  enableGo = false;
}
```

### Contoh: Aktifkan Rust (Cargo)
```nix
{
  enableNodeJS = false;
  enableRust = true;     # ← Set ke true
  enableBun = false;
  enablePython = false;
  enableGo = false;
}
```

### Contoh: Aktifkan Multiple Tools
```nix
{
  enableNodeJS = true;   # ← Node.js
  enableRust = true;     # ← Rust
  enableBun = false;
  enablePython = true;   # ← Python
  enableGo = false;
}
```

## 🔄 Apply Changes

Setelah mengedit `dev-config.nix`, rebuild konfigurasi:

```bash
# Mudah! Gunakan alias yang sudah tersedia:
hm-switch

# Atau gunakan script:
./hm-rebuild.sh

# Atau command lengkap:
home-manager switch --flake .#hades
```

## ✨ Apa yang Terinstall?

### System Tools (selalu aktif)
- vim, btop, gdu, ranger, trash-cli, unzip
- neofetch, man, direnv, nix-direnv

### CLI Tools (selalu aktif)
- bat, eza, fd, ripgrep, jq, fzf
- zoxide, lazygit

### Development Tools (optional)

**Node.js** (`dev/nodejs.nix`):
- nodejs_22 (LTS)
- npm & npx (included)

**Rust** (`dev/rust.nix`):
- cargo (package manager)
- rustc (compiler)
- rust-analyzer (LSP)
- clippy (linter)
- rustfmt (formatter)

**Bun** (`dev/bun.nix`):
- bun (fast all-in-one JavaScript runtime)

**Python** (`dev/python.nix`):
- python3 (interpreter)
- pip (package manager)
- virtualenv

**Go** (`dev/go.nix`):
- go (compiler and tools)

## 🎯 Tips

1. **Jangan install semua** - Pilih hanya yang Anda butuhkan untuk menghemat disk space
2. **Gunakan devShells** - Untuk project-specific tools, gunakan `flake.nix` devShells
3. **Update berkala** - Run `nix flake update` untuk mendapatkan versi terbaru
