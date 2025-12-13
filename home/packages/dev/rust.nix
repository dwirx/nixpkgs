{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Rust Development ===
    cargo         # Rust package manager
    rustc         # Rust compiler
    rust-analyzer # Rust LSP
    clippy        # Rust linter
    rustfmt       # Rust formatter
  ];
}
