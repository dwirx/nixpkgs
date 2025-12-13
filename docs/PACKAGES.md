# 📦 Daftar Packages & Tools

> Dokumentasi lengkap semua packages yang terinstall

## 📊 Overview

Total packages terinstall: **30+**
- Development tools: 3
- Modern CLI tools: 9
- System tools: 3
- File management: 3
- Shell utilities: 6
- Environment tools: 2
- Shell programs: 8

---

## 🛠️ Development Tools

### Bun
- **Version**: Latest
- **Description**: Fast all-in-one JavaScript runtime
- **Command**: `bun`
- **Usage**:
  ```bash
  bun run script.js
  bun install
  bun test
  ```

### Node.js
- **Version**: Latest from unstable
- **Description**: JavaScript runtime
- **Command**: `node`, `npm`
- **Usage**:
  ```bash
  node script.js
  npm install package
  ```

### Cargo (Rust)
- **Version**: Latest
- **Description**: Rust package manager
- **Command**: `cargo`
- **Usage**:
  ```bash
  cargo build
  cargo run
  ```

---

## ⚡ Modern CLI Tools

### Bat
- **Version**: Latest
- **Description**: Cat clone with syntax highlighting
- **Command**: `bat`
- **Replaces**: `cat`
- **Features**:
  - Syntax highlighting
  - Git integration
  - Line numbers
  - Paging
- **Usage**:
  ```bash
  bat file.txt
  bat file.rs  # dengan syntax highlighting
  bat -A file.txt  # show all characters
  ```
- **Alias**: `cat` → `bat`

### Eza
- **Version**: Latest
- **Description**: Modern replacement for ls
- **Command**: `eza`
- **Replaces**: `ls`, `lsd`
- **Features**:
  - Colors
  - Icons (if terminal supports)
  - Git status
  - Tree view
- **Usage**:
  ```bash
  eza
  eza -la
  eza --tree
  eza --git
  ```
- **Aliases**:
  - `ls` → `eza`
  - `la` → `eza -a`
  - `l` → `eza -alh`
  - `ll` → `eza -al`
  - `lt` → `eza --tree`
  - `lta` → `eza -a --tree`

### Fd
- **Version**: Latest
- **Description**: Simple, fast alternative to find
- **Command**: `fd`
- **Replaces**: `find`
- **Features**:
  - Fast
  - User-friendly syntax
  - Respects .gitignore
  - Colored output
- **Usage**:
  ```bash
  fd pattern
  fd -e txt  # only .txt files
  fd -H hidden  # include hidden files
  fd -t f  # only files
  fd -t d  # only directories
  ```

### Ripgrep (rg)
- **Version**: Latest
- **Description**: Recursively search directories for regex
- **Command**: `rg`
- **Replaces**: `grep`
- **Features**:
  - Extremely fast
  - Respects .gitignore
  - Multi-line search
  - Compressed file search
- **Usage**:
  ```bash
  rg pattern
  rg -i pattern  # case insensitive
  rg -A 3 pattern  # show 3 lines after
  rg -B 3 pattern  # show 3 lines before
  rg -t rust pattern  # only rust files
  ```
- **Alias**: `grep` → `rg`

### JQ
- **Version**: Latest
- **Description**: Command-line JSON processor
- **Command**: `jq`
- **Features**:
  - Parse JSON
  - Filter JSON
  - Transform JSON
  - Pretty print
- **Usage**:
  ```bash
  echo '{"name":"test"}' | jq '.'
  cat data.json | jq '.items[]'
  curl api.com/data | jq '.results[0]'
  ```

### FZF
- **Version**: Latest
- **Description**: Command-line fuzzy finder
- **Command**: `fzf`
- **Features**:
  - Interactive filtering
  - Vim integration
  - Ctrl-R history search
  - File search
- **Usage**:
  ```bash
  # Find files
  fd | fzf
  
  # History search (Ctrl-R)
  # File search (Ctrl-T)
  # Directory search (Alt-C)
  
  # Custom usage
  git branch | fzf
  ps aux | fzf
  ```

### Zoxide
- **Version**: Latest
- **Description**: Smarter cd command
- **Command**: `z`
- **Replaces**: `cd`
- **Features**:
  - Learns frequently used directories
  - Jump to directory by partial name
  - Interactive selection
- **Usage**:
  ```bash
  z projects  # jump to ~/projects or ~/work/projects
  z doc  # jump to ~/Documents
  zi  # interactive mode
  ```

### Lazygit
- **Version**: Latest
- **Description**: Terminal UI for git
- **Command**: `lazygit`
- **Features**:
  - Visual git interface
  - Keyboard shortcuts
  - Easy staging/unstaging
  - Branch management
- **Usage**:
  ```bash
  lazygit
  # atau gunakan alias
  lg
  ```
- **Alias**: `lg` → `lazygit`

### GDU
- **Version**: Latest
- **Description**: Fast disk usage analyzer
- **Command**: `gdu`
- **Replaces**: `du`, `ncdu`
- **Features**:
  - Fast scanning
  - Interactive TUI
  - Colored output
  - Export results
- **Usage**:
  ```bash
  gdu
  gdu /path/to/directory
  gdu -d  # show apparent size
  ```

---

## 🖥️ System Tools

### Vim
- **Version**: Latest
- **Description**: Text editor
- **Command**: `vim`
- **Usage**:
  ```bash
  vim file.txt
  ```

### Neovim
- **Version**: Latest
- **Description**: Hyperextensible Vim-based text editor
- **Command**: `nvim`
- **Usage**:
  ```bash
  nvim file.txt
  ```
- **Enabled via**: `programs.neovim.enable = true`

### Btop
- **Version**: Latest
- **Description**: Resource monitor
- **Command**: `btop`
- **Replaces**: `htop`, `top`
- **Features**:
  - Beautiful TUI
  - CPU, Memory, Disk, Network monitoring
  - Process management
  - Theme support
- **Usage**:
  ```bash
  btop
  ```
- **Config**: See `home/programs/btop.nix`
- **Theme**: Dracula

---

## 📁 File Management

### Ranger
- **Version**: Latest
- **Description**: Console file manager with VI key bindings
- **Command**: `ranger`
- **Features**:
  - Vim-like controls
  - File preview
  - Bulk operations
  - Bookmarks
- **Usage**:
  ```bash
  ranger
  ```
- **Keys**:
  - `j/k`: navigate up/down
  - `h/l`: go back/forward
  - `Space`: select
  - `yy`: copy
  - `dd`: cut
  - `pp`: paste

### Trash-CLI
- **Version**: Latest
- **Description**: Command-line interface to freedesktop.org trash
- **Command**: `trash`, `trash-put`, `trash-list`
- **Replaces**: `rm` (safer)
- **Usage**:
  ```bash
  trash-put file.txt  # move to trash
  trash-list  # list trash
  trash-restore  # restore from trash
  trash-empty  # empty trash
  ```
- **Alias**: `rm` → `trash-put`

### Unzip
- **Version**: Latest
- **Description**: Extract compressed files
- **Command**: `unzip`
- **Usage**:
  ```bash
  unzip file.zip
  unzip -l file.zip  # list contents
  ```

---

## 🐚 Shell Utilities

### ZSH
- **Version**: Latest
- **Description**: Extended Bourne shell
- **Command**: `zsh`
- **Config**: `home/programs/zsh.nix`
- **Features**:
  - Oh-My-Zsh integration
  - Auto-suggestions
  - Syntax highlighting
  - Vi mode
  - Custom aliases
- **Plugins**:
  - git
  - sudo
  - vi-mode
  - z

### Fish
- **Version**: Latest
- **Description**: Friendly interactive shell
- **Command**: `fish`
- **Config**: `home/programs/fish.nix`
- **Features**:
  - Auto-suggestions
  - Syntax highlighting
  - Tab completions

### Starship
- **Version**: Latest
- **Description**: Cross-shell prompt
- **Command**: `starship`
- **Config**: `home/programs/starship.nix`
- **Features**:
  - Fast
  - Customizable
  - Git integration
  - Language version display

### Tmux
- **Version**: Latest
- **Description**: Terminal multiplexer
- **Command**: `tmux`
- **Config**: `home/programs/tmux.nix`
- **Features**:
  - Multiple windows
  - Split panes
  - Session management
  - Custom key bindings
- **Prefix**: `` ` `` (backtick)
- **Plugins**:
  - sensible
  - pain-control
  - yank
  - prefix-highlight
  - better-mouse-mode

### ZSH Autosuggestions
- **Description**: Fish-like autosuggestions for zsh
- **Features**: Suggest commands as you type

### ZSH Syntax Highlighting
- **Description**: Syntax highlighting for zsh
- **Features**: Highlight commands in real-time

### FZF-ZSH
- **Description**: FZF integration for ZSH
- **Features**:
  - Ctrl-R: command history
  - Ctrl-T: file search
  - Alt-C: directory search

### Neofetch
- **Version**: Latest
- **Description**: System information tool
- **Command**: `neofetch`
- **Usage**:
  ```bash
  neofetch
  ```
- **Alias**: `nf` → `neofetch`

### Man
- **Description**: Manual pages
- **Command**: `man`
- **Alias**: `mans` - fuzzy search man pages
  ```bash
  mans  # interactive man page selector
  ```

---

## 🔧 Environment Tools

### Direnv
- **Version**: Latest
- **Description**: Environment switcher for shell
- **Command**: `direnv`
- **Config**: `programs.direnv.enable = true`
- **Features**:
  - Auto-load environment
  - Project-specific env vars
  - Nix integration
- **Usage**:
  ```bash
  # Create .envrc
  echo "use flake" > .envrc
  direnv allow
  ```

### Nix-Direnv
- **Version**: Latest
- **Description**: Direnv integration for Nix
- **Config**: `programs.direnv.nix-direnv.enable = true`
- **Features**:
  - Cache nix-shell environments
  - Faster loading
  - Better integration

---

## 🔨 Development Shells

Development shells tersedia melalui `nix develop`:

### Python
```bash
nix develop .#python
```
**Includes**: Python 3

### Bun
```bash
nix develop .#bun
```
**Includes**: Bun runtime

### Go
```bash
nix develop .#go
```
**Includes**: Go compiler

### PNPM
```bash
nix develop .#pnpm
```
**Includes**: Node.js 22 + PNPM

### Node 20
```bash
nix develop .#node20
```
**Includes**: Node.js 20 + Yarn

### Zig
```bash
nix develop .#zig
```
**Includes**: Zig compiler

---

## 📝 Git Tools

### Git
- **Config**: `home/programs/git.nix`
- **Aliases**:
  - `st` → status
  - `cm` → commit -m
  - `br` → branch
  - `ch` → checkout
  - `aa` → add all & status
  - `cma` → add all & commit
  - `acp` → add, commit, push
  - `hist` → pretty log
  - `histg` → graph log

### GitHub CLI (gh)
- **Version**: Latest
- **Description**: GitHub command-line tool
- **Command**: `gh`
- **Enabled via**: `programs.gh.enable = true`
- **Usage**:
  ```bash
  gh repo list
  gh issue list
  gh pr create
  ```

---

## 🎯 Quick Reference

### File Operations
```bash
ls        # list (eza)
cat       # view (bat)
grep      # search (ripgrep)
fd        # find files
z         # jump to directory (zoxide)
ranger    # file manager
trash     # safe delete
```

### Git Operations
```bash
git st    # status
git hist  # history
lg        # lazygit TUI
gh        # GitHub CLI
```

### System Info
```bash
btop      # resource monitor
gdu       # disk usage
neofetch  # system info
```

### Development
```bash
nix develop .#python   # Python shell
nix develop .#bun      # Bun shell
nix develop .#go       # Go shell
```

---

## 🔄 Update Packages

```bash
# Update all
nix flake update

# Update specific
nix flake lock --update-input nixpkgs-unstable

# Apply updates
nix run github:nix-community/home-manager/release-25.05 -- switch --flake .#hades
```

---

## 📚 Package Sources

All packages dari:
- **nixpkgs-unstable**: Default source (rolling release)
- **nixpkgs-stable**: Release 25.05 (jika perlu stabilitas)
- **nixpkgs-master**: Bleeding edge (jika butuh fitur terbaru)

Untuk menggunakan package dari source tertentu, lihat [CONFIGURATION.md](./CONFIGURATION.md).

---

## 🔍 Search Packages

```bash
# Search di nixpkgs
nix search nixpkgs package-name

# Search di web
# https://search.nixos.org/packages

# Lihat info package
nix-env -qa package-name
nix-env -qaP package-name  # with attribute path
```

---

## ✅ Installed Packages Checklist

- [x] bun
- [x] nodejs
- [x] cargo
- [x] bat
- [x] eza
- [x] fd
- [x] ripgrep
- [x] jq
- [x] fzf
- [x] zoxide
- [x] lazygit
- [x] vim
- [x] neovim
- [x] gdu
- [x] btop
- [x] ranger
- [x] trash-cli
- [x] unzip
- [x] zsh + extensions
- [x] fish
- [x] starship
- [x] tmux + plugins
- [x] neofetch
- [x] man
- [x] direnv
- [x] nix-direnv
- [x] git + gh

**Total: 30+ packages** ✨
