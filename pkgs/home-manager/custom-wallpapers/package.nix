{
  lib,
  stdenvNoCC,
}:
stdenvNoCC.mkDerivation {
  name = "custom-wallpapers";
  src = ./pictures;

  dontBuild = true;
  dontPatch = true;
  dontFixup = true;

  installPhase = ''
    mkdir -p $out/share/wallpapers

    cp -r $src/* $out/share/wallpapers/
  '';

  meta = {
    description = "Custom KDE Plasma wallpapers";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.all;
  };
}
