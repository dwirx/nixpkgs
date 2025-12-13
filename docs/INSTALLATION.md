# 📥 Panduan Instalasi Lengkap

> Panduan step-by-step instalasi Nix dan Home Manager dengan konfigurasi ini

## 📋 Prasyarat

- OS: Linux (tested on Ubuntu, Fedora, Arch, Debian)
- Internet connection
- Terminal access
- User dengan sudo privileges (untuk multi-user installation)

---

## 🎯 Metode Instalasi

### Metode 1: One-Liner (Recommended)

```bash
bash <(curl -L url.dwirz.my.id/nixpkgs)
```

**Kelebihan:**
- Paling mudah dan cepat
- Otomatis handle semua step
- Error handling built-in

---

### Metode 2: Manual Installation

#### Step 1: Install Nix

**Opsi A: Determinate Systems Installer (Recommended)**

```bash
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
```

**Kelebihan:**
- Otomatis enable flakes
- Built-in uninstaller
- Support systemd
- SELinux compatible

**Opsi B: Official Nix Installer (Multi-user)**

```bash
sh <(curl -L https://nixos.org/nix/install) --daemon
```

Kemudian enable flakes:
```bash
mkdir -p ~/.config/nix
echo 'experimental-features = nix-command flakes' >> ~/.config/nix/nix.conf
```

**Opsi C: Official Nix Installer (Single-user)**

```bash
sh <(curl -L https://nixos.org/nix/install) --no-daemon
```

Kemudian enable flakes:
```bash
mkdir -p ~/.config/nix
echo 'experimental-features = nix-command flakes' >> ~/.config/nix/nix.conf
```

#### Step 2: Verifikasi Instalasi Nix

```bash
# Cek versi
nix --version

# Test nix command
nix-env --version

# Cek flakes enabled
nix flake --help
```

**Expected output:**
```
nix (Nix) 2.33.0 or higher
```

#### Step 3: Clone Repository

```bash
# Buat direktori config
mkdir -p ~/.config

# Clone ke lokasi standard
git clone https://github.com/dwirx/nixpkgs.git ~/.config/nixpkgs

# Atau untuk development
git clone https://github.com/dwirx/nixpkgs.git ~/nixsaya/nixpkgs
```

#### Step 4: Edit Konfigurasi (Opsional)

Edit `home/home.nix` untuk customize username:

```bash
cd ~/.config/nixpkgs
nano home/home.nix
```

Ubah:
```nix
home = {
  username = "hades";  # Ganti dengan username Anda
  homeDirectory = "/home/${config.home.username}";
  stateVersion = "25.05";
  enableNixpkgsReleaseCheck = false;
};
```

#### Step 5: Apply Konfigurasi Home Manager

```bash
cd ~/.config/nixpkgs

# Method A: Using nix run (recommended, no install needed)
nix run github:nix-community/home-manager/release-25.05 -- switch --flake .#hades

# Method B: Using installed home-manager
home-manager switch --flake .#hades
```

**First run akan:**
1. Download semua packages
2. Build konfigurasi
3. Setup dotfiles
4. Link semua binaries

**Waktu:** ~5-15 menit tergantung koneksi internet

#### Step 6: Reload Shell

```bash
# Untuk bash
source ~/.bashrc

# Untuk zsh
source ~/.zshrc

# Atau restart terminal
```

---

## 🔧 Konfigurasi Post-Install

### 1. Setup Shell (ZSH)

Jika menggunakan ZSH sebagai default shell:

```bash
# Lihat shell tersedia
cat /etc/shells

# Tambahkan nix zsh (jika belum ada)
which zsh | sudo tee -a /etc/shells

# Ganti default shell
chsh -s $(which zsh)

# Logout dan login kembali
```

### 2. Setup Direnv

Direnv sudah terinstall, tinggal test:

```bash
# Buat test project
mkdir ~/test-direnv
cd ~/test-direnv

# Buat flake.nix
cat > flake.nix << 'EOF'
{
  description = "Test direnv";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  outputs = { nixpkgs, ... }: {
    devShells.x86_64-linux.default = nixpkgs.legacyPackages.x86_64-linux.mkShell {
      packages = [ nixpkgs.legacyPackages.x86_64-linux.hello ];
    };
  };
}
EOF

# Buat .envrc
echo "use flake" > .envrc

# Allow direnv
direnv allow

# Test
hello
```

### 3. Setup Git

Konfigurasi git user (jika belum):

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### 4. Setup GitHub CLI (gh)

```bash
# Login ke GitHub
gh auth login

# Test
gh repo list
```

---

## 📦 Verifikasi Instalasi

### Test Commands

```bash
# Modern CLI tools
eza --version
bat --version
ripgrep --version
fd --version
zoxide --version
fzf --version

# Development tools
bun --version
node --version
cargo --version

# Shell tools
zsh --version
fish --version
starship --version
tmux -V

# System tools
btop --version
gdu --version
ranger --version

# Editor
nvim --version
```

### Test Aliases

```bash
# File listing
ls
la
ll
lt

# File viewing
cat ~/.zshrc

# Search
grep "test" ~/.zshrc

# Git
git st
git hist
```

### Test Development Shells

```bash
# Python
nix develop ~/.config/nixpkgs#python
python --version
exit

# Bun
nix develop ~/.config/nixpkgs#bun
bun --version
exit

# Go
nix develop ~/.config/nixpkgs#go
go version
exit
```

---

## 🔄 Update dan Maintenance

### Update Packages

```bash
cd ~/.config/nixpkgs

# Update flake.lock
nix flake update

# Apply updates
nix run github:nix-community/home-manager/release-25.05 -- switch --flake .#hades
```

### Update Specific Input

```bash
# Update hanya nixpkgs-unstable
nix flake lock --update-input nixpkgs-unstable

# Update hanya home-manager
nix flake lock --update-input home-manager
```

### Rollback ke Generasi Sebelumnya

```bash
# List generasi
home-manager generations

# Rollback ke generasi sebelumnya
home-manager switch --rollback

# Atau activate generasi spesifik
/nix/var/nix/profiles/per-user/$USER/home-manager-<N>-link/activate
```

---

## 🗑️ Uninstall

### Uninstall Home Manager

```bash
# Edit home.nix
nano ~/.config/nixpkgs/home/home.nix

# Tambahkan
{ config, pkgs, ... }: {
  home = {
    username = "hades";
    homeDirectory = "/home/${config.home.username}";
    stateVersion = "25.05";
  };
  
  uninstall = true;  # Add this line
}

# Apply (akan remove semua managed files)
nix run github:nix-community/home-manager/release-25.05 -- switch --flake .#hades
```

### Uninstall Nix

**Jika pakai Determinate Systems Installer:**
```bash
/nix/nix-installer uninstall
```

**Jika pakai Official Installer:**

Multi-user:
```bash
sudo rm -rf /nix
sudo rm -rf /etc/nix
sudo rm -rf ~/.nix-profile
sudo rm -rf ~/.nix-defexpr
sudo rm -rf ~/.nix-channels
sudo userdel nixbld{1..32}
sudo groupdel nixbld
```

Single-user:
```bash
rm -rf /nix
rm -rf ~/.nix-profile
rm -rf ~/.nix-defexpr
rm -rf ~/.nix-channels
```

Kemudian remove dari shell profile:
```bash
# Edit ~/.bashrc atau ~/.zshrc
# Hapus baris yang mengandung /nix
```

---

## 🐛 Common Issues

### Issue: "nix: command not found"

**Solusi:**
```bash
# Source nix profile
source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh

# Atau tambahkan ke ~/.bashrc
echo 'source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' >> ~/.bashrc
```

### Issue: "experimental-features error"

**Solusi:**
```bash
mkdir -p ~/.config/nix
echo 'experimental-features = nix-command flakes' >> ~/.config/nix/nix.conf
```

### Issue: Permission denied

**Solusi:**
```bash
# Pastikan user dalam group nix-users (multi-user)
groups

# Atau gunakan single-user installation
sh <(curl -L https://nixos.org/nix/install) --no-daemon
```

### Issue: "error: stateVersion not supported"

**Solusi:** Update home-manager ke release-25.05
```bash
nix flake lock --update-input home-manager
```

---

## 📚 Referensi

- [Nix Manual](https://nixos.org/manual/nix/stable/)
- [Home Manager Manual](https://nix-community.github.io/home-manager/)
- [Nixpkgs Manual](https://nixos.org/manual/nixpkgs/stable/)
- [Determinate Systems](https://determinate.systems/)

---

## ✅ Checklist Instalasi

- [ ] Nix terinstall
- [ ] Flakes enabled
- [ ] Repository cloned
- [ ] Username disesuaikan
- [ ] Home Manager applied
- [ ] Shell reloaded
- [ ] Commands tested
- [ ] Development shells tested
- [ ] Direnv setup (optional)
- [ ] Git configured
- [ ] Dokumentasi dibaca

**Selamat! Instalasi selesai! 🎉**
