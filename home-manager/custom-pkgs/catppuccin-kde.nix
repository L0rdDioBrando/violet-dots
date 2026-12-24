{
  stdenv,
  pkgs,
  ...
}:
let
  flavour = "Macchiato";
  accent = "Lavender";
  version = "0.4.0";
in
stdenv.mkDerivation {
  pname = "catppuccin-kde";
  version = "${version}";
  src = pkgs.fetchzip {
    url = "https://github.com/catppuccin/kde/releases/download/v${version}/${flavour}-color-schemes.tar.gz";
    sha256 = "sha256-QARpVuR89wHZfJciQdtPWAmWFrrr+R9i0kHUMDwwN40=";
  };
  installPhase = ''
    mkdir -p $out/scheme
    cp Catppuccin${flavour}${accent}.colors $out/scheme/Catppuccin${flavour}${accent}.colors
  '';
  doCheck = false;
}
