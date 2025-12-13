# ═══════════════════════════════════════════════════════════
# 🛠️  KONFIGURASI DEVELOPMENT TOOLS
# ═══════════════════════════════════════════════════════════
# Pilih development tools yang ingin diinstall
# Set ke `true` untuk mengaktifkan, `false` untuk menonaktifkan
# ═══════════════════════════════════════════════════════════

{
  # Node.js Development (nodejs, npm, npx, pnpm)
  enableNodeJS = true;
  
  # Rust Development (cargo, rustc, rust-analyzer, clippy, rustfmt)
  enableRust = false;
  
  # Bun JavaScript Runtime (alternatif Node.js yang lebih cepat)
  # NOTE: Bun memerlukan CPU dengan AVX2 support
  enableBun = false;
  
  # Python Development (python3, pip)
  enablePython = false;
  
  # Go Development (go compiler)
  enableGo = false;
}
