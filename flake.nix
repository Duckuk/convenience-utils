{
  description = "Flake for convenience-utils";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystemPassThrough (system: let
      base = import ./default.nix {
        inherit system;
        pkgs = import nixpkgs {inherit system;};
      };

      apps.${system} = {
        vp9-compress = {
          type = "app";
          program = "${base.packages.${system}.default}/bin/vp9-compress";
        };
        tar-zstd-compress = {
          type = "app";
          program = "${base.packages.${system}.default}/bin/tar-zstd-compress";
        };
      };
    in {
      inherit
        (base)
        packages
        overlays
        nixosModules
        ;

      inherit apps;
    });
}
