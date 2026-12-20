{
  pkgs,
  lib,
  fetchFromGitHub,
  makeBinaryWrapper,
  gnutar,
  zstd,
  ffmpeg_7-full,
}:
pkgs.rustPlatform.buildRustPackage {
  pname = "convenience-utils";
  version = "1.0.0";

  nativeBuildInputs = [
    makeBinaryWrapper
  ];

  buildInputs = [
    gnutar
    zstd
    ffmpeg_7-full
  ];

  src = ../.;

  cargoHash = "sha256-X+39UxZkilUdE9yix7TVzBhZ3nun74OfgoulY92cJIc=";

  postFixup = ''
    wrapProgram $out/bin/tar-zstd-compress \
      --prefix PATH : ${lib.makeBinPath [gnutar zstd]}
    wrapProgram $out/bin/vp9-compress \
      --prefix PATH : ${lib.makeBinPath [ffmpeg_7-full]}
  '';

  meta = with lib; {
    homepage = "https://github.com/Duckuk/convenience-utils";
    description = "Simple wrappers around various programs for my own convenience.";
    license = getLicenseFromSpdxId "LGPL-3.0-or-later";
    platforms = lib.platforms.linux;
  };
}
