let
  sources = import ./npins;
in
  {
    pkgs ? import sources.nixpkgs {},
    system ? builtins.currentSystem,
  }: let
    overlay = import ./nix/overlay.nix;
  in {
    packages.${system} = rec {
      convenience-utils = pkgs.callPackage ./nix/package.nix {};
      default = convenience-utils;
    };
    overlays.default = overlay;
    nixosModules.default = {...}: {nixpkgs.overlays = [overlay];};
  }
