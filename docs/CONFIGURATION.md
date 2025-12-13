# ⚙️ Panduan Konfigurasi

> Penjelasan detail tentang struktur dan konfigurasi Home Manager

## 📁 Struktur Directory

```
nixpkgs/
├── flake.nix              # Main flake configuration
├── flake.lock             # Lock file untuk reproducibility
├── devShells.nix          # Development shell definitions
├── lib.nix                # Library functions
├── home/
│   ├── home.nix           # Main home configuration
│   ├── packages.nix       # Package declarations
│   └── programs/
│       ├── default.nix    # Program imports
│       ├── btop.nix       # Btop configuration
│       ├── fish.nix       # Fish shell config
│       ├── git.nix        # Git configuration
│       ├── gpg.nix        # GPG configuration
│       ├── starship.nix   # Starship prompt
│       ├── tmux.nix       # Tmux configuration
│       ├── tools.nix      # CLI tools config
│       └── zsh.nix        # ZSH configuration
├── template/              # Project templates
│   ├── flake.nix          # Generic template
│   ├── rust/
│   ├── zig/
│   └── ocaml/
└── docs/                  # Documentation
```

---

## 🔧 File Konfigurasi Utama

### 1. flake.nix

File utama yang mendefinisikan inputs dan outputs.

```nix
{
  description = "Hades nix System";

  inputs = {
    ## -- nixpkgs
    nixpkgs-master.url = "github:NixOS/nixpkgs/master";
    nixpkgs-stable.url = "github:NixOS/nixpkgs/release-25.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixpkgs.follows = "nixpkgs-unstable";
    
    home-manager = {
      url = "github:nix-community/home-manager/release-25.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixpkgs-master, nixpkgs-stable, nixpkgs-unstable, home-manager }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
      };
    in {
      homeConfigurations = {
        hades = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [ ./home/home.nix ];
        };
      };

      devShells.x86_64-linux = import ./devShells.nix { inherit pkgs; };
    };
}
```

**Penjelasan:**

- **inputs**: Sumber packages
  - `nixpkgs-master`: Bleeding edge packages
  - `nixpkgs-stable`: Release 25.05 (stable)
  - `nixpkgs-unstable`: Rolling release
  - `nixpkgs.follows`: Default ke unstable
  - `home-manager`: Release 25.05

- **outputs**: Apa yang di-expose
  - `homeConfigurations`: Home Manager config
  - `devShells`: Development shells

---

### 2. home/home.nix

Konfigurasi utama Home Manager.

```nix
{ config, pkgs, ... }: {
  home = {
    username = "hades";
    homeDirectory = "/home/${config.home.username}";
    stateVersion = "25.05";
    enableNixpkgsReleaseCheck = false;
  };

  imports = [
    ./packages.nix
    ./programs
  ];
}
```

**Penjelasan:**

- `username`: Username sistem Anda
- `homeDirectory`: Auto-generate dari username
- `stateVersion`: Versi Home Manager (25.05)
- `enableNixpkgsReleaseCheck`: Disable warning version mismatch
- `imports`: Import konfigurasi lain

**Customize:**
```nix
# Ganti username
username = "your-username";

# Manual home directory (jika perlu)
homeDirectory = "/custom/path";
```

---

### 3. home/packages.nix

Daftar packages yang akan diinstall.

```nix
{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Development ===
    bun
    nodejs
    cargo

    # === Modern CLI Tools ===
    bat           # cat replacement with syntax highlighting
    eza           # modern ls replacement with git integration
    fd            # modern find replacement
    ripgrep       # grep replacement (faster)
    jq            # JSON processor
    fzf           # fuzzy finder
    zoxide        # smarter cd command
    lazygit       # git TUI

    # === System Tools ===
    vim
    gdu           # disk usage analyzer
    btop          # modern htop replacement

    # === File Management ===
    ranger        # file manager
    trash-cli     # safe rm
    unzip

    # === Shell Utilities ===
    zsh-autosuggestions
    zsh-syntax-highlighting
    fzf-zsh
    neofetch
    man

    # === Environment ===
    direnv
    nix-direnv
  ];
}
```

**Menambah Package:**
```nix
# Cari package
nix search nixpkgs package-name

# Tambahkan ke home.packages
home.packages = with pkgs; [
  # ... existing packages
  
  # New packages
  htop
  wget
  curl
];
```

---

### 4. devShells.nix

Development shells untuk berbagai bahasa.

```nix
{ pkgs, ... }: {
  default = pkgs.mkShell {
    name = "devshell";
    description = "Development shell";
    buildInputs = [ ];
  };
  
  python = pkgs.mkShell {
    buildInputs = [ pkgs.python3 ];
  };
  
  bun = pkgs.mkShell {
    buildInputs = [ pkgs.bun ];
  };
  
  go = pkgs.mkShell {
    buildInputs = [ pkgs.go ];
  };
  
  pnpm = pkgs.mkShell {
    description = "Nodejs with PNPM";
    buildInputs = with pkgs; [
      nodejs_22
      (nodePackages.pnpm.override { nodejs = nodejs_22; })
    ];
  };
  
  zig = pkgs.mkShell {
    description = "Zig development environment";
    buildInputs = with pkgs; [ zig ];
  };
}
```

**Menambah Shell Baru:**
```nix
# Contoh: Ruby shell
ruby = pkgs.mkShell {
  description = "Ruby development environment";
  buildInputs = with pkgs; [
    ruby_3_2
    bundler
  ];
};
```

**Penggunaan:**
```bash
nix develop .#python
nix develop .#ruby
```

---

## 🔨 Konfigurasi Programs

### ZSH Configuration (home/programs/zsh.nix)

```nix
{ lib, ... }: {
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    enableCompletion = true;
    syntaxHighlighting.enable = true;
    defaultKeymap = "viins";

    oh-my-zsh = {
      enable = true;
      plugins = [ "git" "sudo" "vi-mode" "z" ];
    };

    shellAliases = {
      # Modern tools
      ls = lib.mkForce "eza";
      cat = "bat";
      grep = "rg";
      
      # Git shortcuts
      g = "git";
      lg = "lazygit";
    };
  };
}
```

**Customize Aliases:**
```nix
shellAliases = {
  # ... existing aliases
  
  # Custom aliases
  ll = "eza -la";
  update = "nix flake update && home-manager switch --flake .";
  clean = "nix-collect-garbage -d";
};
```

---

### Git Configuration (home/programs/git.nix)

```nix
{ ... }: {
  programs.git = {
    enable = true;
    aliases = {
      # Basic
      st = "status";
      cm = "commit -m";
      br = "branch";
      ch = "checkout";
      
      # Combined
      cma = "!git add -A && git commit -m";
      acp = "!git add . && git commit -m \"$1\" && git push";
      
      # History
      hist = "log --pretty=format:'%C(yellow)%h %ad%Cred%d %Creset%s%Cgreen [%cn]' --decorate --date=short";
    };
  };
  
  programs.gh.enable = true;
}
```

**Add User Config:**
```nix
programs.git = {
  enable = true;
  userName = "Your Name";
  userEmail = "your.email@example.com";
  
  # ... rest of config
};
```

---

### Tmux Configuration (home/programs/tmux.nix)

```nix
{ pkgs, ... }: {
  programs.tmux = {
    enable = true;
    mouse = true;
    prefix = "`";
    keyMode = "vi";
    historyLimit = 10000;
    baseIndex = 1;
    escapeTime = 1;
    shell = "${pkgs.zsh}/bin/zsh";

    plugins = with pkgs.tmuxPlugins; [
      sensible
      pain-control
      yank
      prefix-highlight
      better-mouse-mode
    ];
  };
}
```

---

### Btop Configuration (home/programs/btop.nix)

```nix
{ ... }: {
  programs.btop = {
    enable = true;
    settings = {
      color_theme = "dracula";
      theme_background = false;
      vim_keys = false;
      rounded_corners = true;
      graph_symbol = "braille";
      update_ms = 250;
      proc_sorting = "cpu lazy";
      cpu_single_graph = false;
      show_uptime = true;
      temp_scale = "celsius";
    };
  };
}
```

**Theme Options:**
- dracula
- nord
- gruvbox
- monokai
- solarized-dark
- solarized-light

---

## 🎨 Customization Tips

### 1. Menggunakan Package dari Channel Berbeda

```nix
{ pkgs, ... }: 
let
  # Import stable packages
  pkgs-stable = import <nixpkgs-stable> { system = "x86_64-linux"; };
in {
  home.packages = [
    pkgs.neovim        # from unstable
    pkgs-stable.firefox  # from stable
  ];
}
```

### 2. Override Package

```nix
{ pkgs, ... }: {
  home.packages = [
    (pkgs.neovim.override {
      vimAlias = true;
      viAlias = true;
    })
  ];
}
```

### 3. Custom Activation Scripts

```nix
{ config, lib, pkgs, ... }: {
  home.activation = {
    myActivationAction = lib.hm.dag.entryAfter ["writeBoundary"] ''
      echo "Running custom activation script"
      # Your commands here
    '';
  };
}
```

### 4. Environment Variables

```nix
{ ... }: {
  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    BROWSER = "firefox";
    TERMINAL = "alacritty";
  };
}
```

### 5. XDG Directories

```nix
{ ... }: {
  xdg = {
    enable = true;
    userDirs = {
      enable = true;
      desktop = "$HOME/Desktop";
      documents = "$HOME/Documents";
      download = "$HOME/Downloads";
      music = "$HOME/Music";
      pictures = "$HOME/Pictures";
      videos = "$HOME/Videos";
    };
  };
}
```

---

## 🔄 Apply Changes

Setelah mengubah konfigurasi:

```bash
# Build tanpa activate (test)
nix build .#homeConfigurations.hades.activationPackage

# Apply perubahan
nix run github:nix-community/home-manager/release-25.05 -- switch --flake .#hades

# Atau jika sudah install home-manager
home-manager switch --flake .#hades
```

---

## 📚 Referensi Lanjutan

- [Home Manager Options](https://nix-community.github.io/home-manager/options.xhtml)
- [Nixpkgs Package Search](https://search.nixos.org/packages)
- [Nix Language Basics](https://nixos.org/manual/nix/stable/language/)
- [Flakes RFC](https://nixos.wiki/wiki/Flakes)

---

## 💡 Best Practices

1. **Commit sebelum apply:** Pastikan git commit setiap perubahan
2. **Test dulu:** Build dulu sebelum switch
3. **Minimal changes:** Ubah sedikit-sedikit, test, lalu lanjut
4. **Dokumentasi:** Tulis komentar untuk konfigurasi kompleks
5. **Backup:** Git adalah backup terbaik
6. **Update berkala:** Update flake.lock seminggu sekali
7. **Read errors:** Baca error message dengan teliti
8. **Use search:** Gunakan `nix search` untuk cari packages
