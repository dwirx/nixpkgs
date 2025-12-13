{ pkgs, ... }: {
  home.packages = with pkgs; [
    # === Node.js Development ===
    nodejs_22     # Latest LTS Node.js (npm & npx included)
    nodePackages.pnpm  # Fast, disk space efficient package manager
  ];
}
