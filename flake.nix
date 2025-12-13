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
    in
    {
      # devShells.x86_64-linux = {
      #   default = pkgs.mkShell {
      #     buildInputs = [ ];
      #   };
      #
      #   python = pkgs.mkShell {
      #     buildInputs =
      #       [
      #         pkgs.bat
      #         pkgs.git
      #         pkgs.gdu
      #       ];
      #   };
      # };

      homeConfigurations = {
        hades = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [ ./home/home.nix ];
        };
      };

      # Mengimpor konfigurasi devShells dari devShells.nix dengan meneruskan pkgs
      devShells.x86_64-linux = import ./devShells.nix { inherit pkgs; };
    };
}
