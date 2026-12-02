{
  buildBinTool,
  allwpilibSources,
  frc-nix-maintainers,
}:

buildBinTool {
  pname = "datalogtool";

  humanName = "DataLogTool";

  artifactHashes = {
    linuxarm64 = "sha256-j7B2wwAkPvviH0+Jj3lUjl0zh4Yxz7VmQHVn6kDA1KM=";
    linuxx86-64 = "sha256-x63Y9k5IRrabTffjDlg6IeZiLVDMO+9m2c9NMalEssY=";
    osxuniversal = "sha256-v3Ys/D1XiKluJisoNmpV56eUEQ42bur7zckkmjgkuXI=";
  };

  iconPng = "${allwpilibSources}/tools/datalogtool/src/main/native/resources/dlt-512.png";

  meta = {
    description = "A tool for downloading logs from FRC robots";
    maintainers = with frc-nix-maintainers; [ taciturnaxolotl ];
  };
}
