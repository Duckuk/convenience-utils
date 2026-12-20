let
  sources = import ./npins;
in
  {
    pkgs ? import sources.nixpkgs {},
  }:
    pkgs.mkShell {
      packages = with pkgs; [
        cargo
        rustc
        clippy
        rustfmt
      ];
    }
