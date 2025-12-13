{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Node.js Development ===
    nodejs_22     # Latest LTS Node.js
    # npm dan npx sudah termasuk dalam nodejs
  ];
}
