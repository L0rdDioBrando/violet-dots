{
  stdenv,
  fetchurl,
  pkgs,
  ...
}:
let
  version = "1.15.0-beta.5";
in
stdenv.mkDerivation {
  pname = "sing-box";
  version = "${version}";
  src = fetchurl {
    url = "https://github.com/SagerNet/sing-box/releases/download/v${version}/sing-box-${version}-linux-amd64.tar.gz";
    sha256 = "sha256:7dc15f82b55ee52898286873e67fa8b32247a5f4de872ab4f7ab0cab79c54d90";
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
