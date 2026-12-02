{ appimageTools, fetchurl, lib }:

let
  pname = "r2modman";
  version = "3.2.21";
  src = fetchurl {
    url = "https://github.com/ebkr/r2modmanPlus/releases/download/v${version}/r2modman-${version}.AppImage";
    hash = "sha256-/yViyVA8SEF9LKM1iWcDDb8+nzGOvhxVRxkUV+CdMbY=";
  };
  contents = appimageTools.extractType2 { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;
  extraInstallCommands = ''
    install -Dm444 ${contents}/r2modman.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/r2modman.desktop \
      --replace-fail 'Exec=AppRun' 'Exec=r2modman'
    cp -r ${contents}/usr/share/icons $out/share/ 2>/dev/null || true
  '';
}