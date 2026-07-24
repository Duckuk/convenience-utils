{
  pkgs ? <nixpkgs>,
  flake ? false,
}: {
  packages = rec {
    convenience-utils = pkgs.callPackage ./nix/package.nix {};
    default = convenience-utils;
  };
  overlays.default =
    if flake == false
    then (import ./nix/overlay.nix)
    else {};
}
