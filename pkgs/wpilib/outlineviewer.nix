{
  buildBinTool,
  allwpilibSources,
  frc-nix-maintainers,
}:

buildBinTool {
  pname = "outlineviewer";

  humanName = "OutlineViewer";

  artifactHashes = {
    linuxarm64 = "sha256-Wgsh8FCvFcSkfmPMZ4JfT/bvcBaWQO317g92RkgTVMQ=";
    linuxx86-64 = "sha256-EJ+8MTpz2KdOyCldx2DrskFFK4m9jbdy88g7Xu7UeZM=";
    osxuniversal = "sha256-z4M/IfZ2BoOTAEAHxmtM9R1CVSOplHMTR+vf/jZIyjY=";
  };

  iconPng = "${allwpilibSources}/tools/outlineviewer/src/main/native/resources/ov-512.png";

  meta = {
    description = "A utility used to view, modify and add to the contents of NetworkTables";
    maintainers = with frc-nix-maintainers; [ taciturnaxolotl ];
  };
}
