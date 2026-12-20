{
  buildBinTool,
  allwpilibSources,
  frc-nix-maintainers,
}:

buildBinTool {
  pname = "datalogtool";

  humanName = "DataLogTool";

  artifactHashes = {
    linuxarm64 = "sha256-TEIU9oo9Xa9r4XMwuEwGLxOpudWzSFzhWnzp4Oxzl7U=";
    linuxx86-64 = "sha256-updSI2hF5JJ66+Fzk28XN5BJC99XSDoFVqgmBi07knA=";
    osxuniversal = "sha256-MGXMej9/IkxzfQCkqKlqZ8SASwNOyzzlLOSlAlIAtlo=";
  };

  iconPng = "${allwpilibSources}/tools/datalogtool/src/main/native/resources/dlt-512.png";

  meta = {
    description = "A tool for downloading logs from FRC robots";
    maintainers = with frc-nix-maintainers; [ taciturnaxolotl ];
  };
}
