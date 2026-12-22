{
  stdenv,
  fetchurl,
  pkgs,
  ...
}:
let
  version = "1.15.0-beta.4";
in
stdenv.mkDerivation {
  pname = "sing-box";
  version = "${version}";
  src = fetchurl {
    url = "https://github.com/SagerNet/sing-box/releases/download/v${version}/sing-box-${version}-linux-amd64.tar.gz";
    sha256 = "sha256:33956e3565c410bfe62ed5d31b5eeb201283a48276745403f5900617cb703ce6";
  };
  buildInputs = [ pkgs.stdenv.cc.cc.lib ];
  installPhase = ''
    mkdir -p $out/bin
    cp sing-box $out/bin/sing-box
    cp libcronet.so $out/bin/libcronet.so
    chmod +x $out/bin/sing-box
  '';
  doCheck = false;
}
