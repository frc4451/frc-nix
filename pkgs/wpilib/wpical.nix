{
  buildBinTool,
  allwpilibSources,
  gfortran,
  frc-nix-maintainers,
}:

buildBinTool {
  pname = "wpical";

  humanName = "wpical";

  artifactHashes = {
    linuxarm64 = "sha256-wXWhbCWxqWMVnPKBogSpfIlPjvEy7tdIxy2u7qlhcUc=";
    linuxx86-64 = "sha256-xdFPk1AFXp+ETD+pbu7ObFVhzqB6KN2kfpt559R1T7Q=";
    osxuniversal = "sha256-ES8TsccVI8xs5dAY9F2ONK1KeaD2mgcLLMVPbi3kB38=";
  };

  extraLibs = [ gfortran.cc ];

  iconPng = "${allwpilibSources}/tools/wpical/src/main/native/resources/wpical-512.png";

  meta = {
    description = "Field Calibration Tool";
    maintainers = with frc-nix-maintainers; [ taciturnaxolotl ];
  };
}
