# �️ ImmortalNix - Hades Personal NixOS Configuration

[![FlakeHub](https://img.shields.io/endpoint?url=https://flakehub.com/f/dwirx/nixpkgs/badge)](https://flakehub.com/flake/dwirx/nixpkgs)
[![Nix Flakes](https://img.shields.io/badge/Nix-Flakes-blue)](https://nixos.org)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

> A powerful, modular Nix configuration system for development environments, home-manager, and AI-powered CLI tools.

## 🚀 Quick Start

**One-liner install:**
```bash
bash <(curl -L https://link.dwx.my.id/nixpkgs)
```

```bash
curl -L https://link.dwx.my.id/nixpkgs | sudo bash
```

Or manually:
```bash
# 1. Install Nix (Determinate Systems - recommended)
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install

# 2. Clone this repo
git clone https://github.com/dwirx/nixpkgs.git ~/.config/nixpkgs
cd ~/.config/nixpkgs

# 3. Rebuild Home Manager
./hm-rebuild.sh
```

---

## 🔧 The Technical Stack

- **Nix Flakes**: Pure, reproducible development environments
- **Home Manager**: Declarative user-space configuration management  
- **Modern CLI Tools**: bat, eza, fd, ripgrep, fzf, zoxide, lazygit
- **AI CLI Integration**: Gemini CLI, Claude Code, Cursor, Aider, Codex, OpenCode
- **Development Shells**: Pre-configured environments for Node.js, Python, Rust, Go, Bun
- **Shell Enhancement**: ZSH with Oh-My-Zsh, autosuggestions, syntax highlighting

---

## � Structure

```mermaid
graph LR
    F["🌟 flake.nix"] --> CONFIGS["⚙️ Configurations"]
    F --> DEVSHELLS["🐚 DevShells"]
    F --> HOME["🏠 Home Manager"]
    
    CONFIGS --> PACKAGES["📦 Packages"]
    CONFIGS --> PROGRAMS["🔧 Programs"]
    
    PACKAGES --> SYSTEM["💻 System Tools"]
    PACKAGES --> CLI["⚡ CLI Tools"]
    PACKAGES --> DEV["🛠️ Dev Tools"]
    PACKAGES --> AI["🤖 AI Tools"]
    
    DEV --> NODEJS["Node.js + pnpm"]
    DEV --> RUST["Rust + cargo"]
    DEV --> PYTHON["Python 3"]
    DEV --> GO["Go compiler"]
    DEV --> BUN["Bun runtime"]
    
    AI --> GEMINI["Gemini CLI ✓"]
    AI --> CLAUDE["Claude Code"]
    AI --> CURSOR["Cursor CLI"]
    AI --> AIDER["Aider"]
    AI --> CODEX["Codex"]
    AI --> OPENCODE["OpenCode"]
    
    PROGRAMS --> ZSH["🐚 ZSH Config"]
    PROGRAMS --> FISH["🐠 Fish Shell"]
    PROGRAMS --> GIT["📚 Git"]
    PROGRAMS --> TMUX["💻 Tmux"]
    PROGRAMS --> STARSHIP["✨ Starship"]
    
    DEVSHELLS --> BUNSHELL["Bun Shell"]
    DEVSHELLS --> PYSHELL["Python Shell"]
    DEVSHELLS --> GOSHELL["Go Shell"]
    DEVSHELLS --> PNPMSHELL["PNPM Shell"]
    DEVSHELLS --> ZIGSHELL["Zig Shell"]
    
    HOME --> DEVCONFIG["dev-config.nix"]
    HOME --> AICONFIG["ai-config.nix"]
    
    classDef configNode fill:#A0C981,stroke:#303446,stroke-width:2px,color:#303446
    classDef moduleNode fill:#D48AEA,stroke:#303446,stroke-width:2px,color:#303446  
    classDef appNode fill:#6CB6EB,stroke:#303446,stroke-width:2px,color:#303446
    classDef aiNode fill:#EF9F76,stroke:#303446,stroke-width:2px,color:#303446
    
    class F,CONFIGS,HOME configNode
    class PACKAGES,PROGRAMS,DEV moduleNode
    class DEVSHELLS,CLI,SYSTEM appNode
    class AI,GEMINI,CLAUDE,CURSOR,AIDER,CODEX,OPENCODE aiNode
```

### Directory Structure

```
nixpkgs/
├── flake.nix              # Main flake configuration
├── hm-rebuild.sh          # Rebuild script ⭐
├── install.sh             # Installation script
├── devShells.nix          # Development shells
├── home/
│   ├── home.nix           # Home Manager entry point
│   ├── packages/          # Package configurations
│   │   ├── default.nix    # Auto-import all packages
│   │   ├── dev-config.nix # Dev tools settings ⭐
│   │   ├── ai-config.nix  # AI tools settings ⭐
│   │   ├── system.nix     # System packages
│   │   ├── cli-tools.nix  # CLI utilities
│   │   ├── ai/            # AI CLI tools (6 tools)
│   │   └── dev/           # Dev environments (5 tools)
│   └── programs/          # Program configurations
│       ├── zsh.nix        # ZSH with Oh-My-Zsh
│       ├── fish.nix       # Fish shell
│       ├── git.nix        # Git config
│       ├── tmux.nix       # Tmux config
│       └── starship.nix   # Starship prompt
└── docs/                  # Documentation
```

---

## 📋 Table of Contents

- [Quick Start](#-quick-start)
- [Technical Stack](#-the-technical-stack)
- [Structure](#-structure)
- [Installation](#-installation)
- [AI CLI Tools](#-ai-cli-tools)
- [Development Tools](#-development-tools)
- [Development Shells](#-development-shells)
- [Usage](#-usage)
- [Documentation](#-documentation)

---

## 📦 Installation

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

## 🤖 AI CLI Tools

ImmortalNix includes 6 powerful AI coding assistants available from nixpkgs:

| Tool | Command | Status | Features | License |
|------|---------|--------|----------|---------|
| **Gemini CLI** | `gemini` | ✅ Active | 1M token context, multimodal, free | Apache 2.0 |
| **Claude Code** | `claude` | ○ | Anthropic's AI assistant | Unfree |
| **Cursor CLI** | `cursor-agent` | ○ | AI terminal from Cursor | Unfree |
| **Aider** | `aider` | ○ | AI pair programming | Apache 2.0 |
| **Codex** | `codex` | ○ | Lightweight coding agent | Apache 2.0 |
| **OpenCode** | `opencode` | ○ | TypeScript/Go AI agent | MIT |

### Activate AI Tools

Edit `home/packages/ai-config.nix`:
```nix
{
  enableGeminiCLI = true;   # Google Gemini ✓
  enableClaudeCode = false;  # Anthropic Claude
  enableCursorCLI = false;   # Cursor
  enableAider = false;       # Aider
  enableCodex = false;       # Codex
  enableOpenCode = false;    # OpenCode
}
```

Then rebuild:
```bash
./hm-rebuild.sh
```

### Usage Examples

```bash
# Gemini CLI - Interactive
gemini

# Code review
gemini "review this code for bugs" < myfile.js

# Generate code
gemini "create a React component for user login"

# Aider - Edit files directly
aider myfile.py --message "add error handling"
```

📚 Full documentation: [home/packages/ai/README.md](home/packages/ai/README.md)

---

## 🛠️ Development Tools

Modular development environments - activate only what you need:

| Tool | Package | Command | Status |
|------|---------|---------|--------|
| **Node.js** | nodejs_22 + pnpm | `node`, `npm`, `pnpm` | ✅ Active |
| **Rust** | cargo + rustc + tools | `cargo`, `rustc` | ○ |
| **Bun** | bun runtime | `bun` | ○ (Requires AVX2) |
| **Python** | python3 + pip | `python`, `pip` | ○ |
| **Go** | go compiler | `go` | ○ |

### Activate Development Tools

Edit `home/packages/dev-config.nix`:
```nix
{
  enableNodeJS = true;   # Node.js 22 + pnpm ✓
  enableRust = false;    # Rust + cargo
  enableBun = false;     # Bun (requires AVX2)
  enablePython = false;  # Python 3
  enableGo = false;      # Go compiler
}
```

Then rebuild:
```bash
./hm-rebuild.sh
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

## � Usage

### Daily Workflow

```bash
# Rebuild configuration
./hm-rebuild.sh

# Update flake inputs & rebuild
./hm-rebuild.sh update

# Check status
./hm-rebuild.sh  # Shows active tools
```

### What Gets Installed?

#### Always Available (System & CLI Tools)

| Category | Tools |
|----------|-------|
| **Modern CLI** | bat, eza, fd, ripgrep, jq, fzf, zoxide |
| **Git Tools** | lazygit, git (configured) |
| **System** | vim, btop, gdu, ranger, neofetch |
| **Shell** | zsh + Oh-My-Zsh, fish, starship prompt |
| **Utilities** | direnv, nix-direnv, trash-cli, unzip |

#### Optional Development Tools

Configure in `home/packages/dev-config.nix`:
- Node.js 22 + npm + pnpm
- Rust + cargo + rust-analyzer + clippy + rustfmt
- Bun runtime (fast JS runtime)
- Python 3 + pip
- Go compiler

#### Optional AI CLI Tools

Configure in `home/packages/ai-config.nix`:
- Gemini CLI (Google) - Free, 1M token context
- Claude Code (Anthropic) - Requires API key
- Cursor CLI - AI-powered terminal
- Aider - AI pair programming
- Codex - Lightweight coding agent
- OpenCode - Terminal AI agent

### Home Manager Commands

```bash
# Rebuild configuration (recommended)
./hm-rebuild.sh

# Or use home-manager directly
home-manager switch --flake .#hades

# Update packages
nix flake update

# Rollback if needed
home-manager generations
home-manager switch --flake .#hades --switch-generation <number>
```

---

## 🐚 Shell Features

### ZSH Configuration

**Plugins Active:**
- Oh-My-Zsh framework
- zsh-autosuggestions (autocomplete from history)
- zsh-syntax-highlighting (valid command highlighting)
- git (aliases & completions)
- sudo (ESC ESC to add sudo)
- vi-mode (vim keybindings)
- z (directory jumping)
- colored-man-pages
- command-not-found

**Custom Aliases:**
```bash
# File listing
ls → eza
la → eza -a
l → eza -alh
ll → eza -al
lt → eza --tree

# Tools
cat → bat (syntax highlighting)
grep → rg (ripgrep)
vim → nvim

# Git
g → git
lg → lazygit

# Nix shortcuts
hm → home-manager
hms → rebuild configuration
```

---

## 📚 Documentation

Detailed documentation for each component:

- [AI Tools Guide](home/packages/ai/README.md) - AI CLI tools setup & usage
- [Packages Overview](home/packages/README.md) - Package structure
- [Installation Guide](docs/INSTALLATION.md) - Complete setup instructions
- [Configuration Guide](docs/CONFIGURATION.md) - Customization options
- [Troubleshooting](docs/TROUBLESHOOTING.md) - Common issues & solutions

---

## ✨ Features

✅ **Modular Design** - Enable only what you need  
✅ **AI-Powered** - 6 AI coding assistants ready to use  
✅ **Modern Tools** - Best CLI utilities pre-configured  
✅ **Reproducible** - Same environment on any machine  
✅ **Fast Rebuild** - One script to update everything  
✅ **Well Documented** - Clear guides for every feature  
✅ **Type Safe** - Nix flakes with proper error handling  
✅ **Auto Status** - See what's active during rebuild  

---

## 🤝 Contributing

Contributions welcome! Feel free to:
- Open issues for bugs or feature requests
- Submit pull requests
- Share your configurations
- Improve documentation

---

## 📄 License

MIT License - See [LICENSE](LICENSE) for details

---

## 🙏 Credits

Built with love using:
- [Nix](https://nixos.org/) - The purely functional package manager
- [Home Manager](https://github.com/nix-community/home-manager) - Declarative user environment
- [Determinate Systems](https://determinate.systems/) - Best Nix installer

---

**Made with ❤️ by Hades**  
*Powered by Nix, enhanced by AI, optimized for developers*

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
