{
  lib,
  appimageTools,
  fetchurl,
}: let
  pname = "cool-retro-term";
  version = "2.0.0-beta2";

  src = fetchurl {
    url = "https://github.com/Swordfish90/cool-retro-term/releases/download/${version}/cool-retro-term-${version}.AppImage";
    sha256 = "6fe2fc09e4fe2fc6d15f25bc4525700160b90cc490f3bed6fe28765735bc8263";
  };

  contents = appimageTools.extract {inherit pname version src;};
in
  appimageTools.wrapType2 {
    inherit pname version src;

    extraInstallCommands = ''
      install -Dm444 ${contents}/usr/share/applications/cool-retro-term.desktop -t $out/share/applications/
      cp -r ${contents}/usr/share/icons $out/share/
    '';

    meta = {
      description = "Terminal emulator mimicking an old CRT display";
      mainProgram = pname;
      platforms = ["x86_64-linux"];
      license = lib.licenses.gpl3Plus;
    };
  }
