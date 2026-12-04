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
    linuxarm64 = "sha256-WPBtdSA/40Z5pMtBqcj0h/458rptEsdLJmVWCTyGREI=";
    linuxx86-64 = "sha256-DTakvD4ZaIXF0YmzqnIGqPrpTyktUhwHoG7t7sOEvK0=";
    osxuniversal = "sha256-9xEsfdJ8w4LMMtB1uKjjE221DFAKPwSYXryNwCUzEcY=";
  };

  extraLibs = [ gfortran.cc ];

  iconPng = "${allwpilibSources}/tools/wpical/src/main/native/resources/wpical-512.png";

  meta = {
    description = "Field Calibration Tool";
    maintainers = with frc-nix-maintainers; [ taciturnaxolotl ];
  };
}
