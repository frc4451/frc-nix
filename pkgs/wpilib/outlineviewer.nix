{
  buildBinTool,
  allwpilibSources,
  frc-nix-maintainers,
}:

buildBinTool {
  pname = "outlineviewer";

  humanName = "OutlineViewer";

  artifactHashes = {
    linuxarm64 = "sha256-jskfJHo2hijfrg+IpCw4/AnJzpZQGahbr8BVGZABSNI=";
    linuxx86-64 = "sha256-mPXXLXgUNKS1r5EQ6iE8grJFjClh6nYyJGMijrLLM1Y=";
    osxuniversal = "sha256-WZauv97gDQKkohvTlmS1MOFEaLN8Jukcl1iuZI/Sw1k=";
  };

  iconPng = "${allwpilibSources}/tools/outlineviewer/src/main/native/resources/ov-512.png";

  meta = {
    description = "A utility used to view, modify and add to the contents of NetworkTables";
    maintainers = with frc-nix-maintainers; [ taciturnaxolotl ];
  };
}
