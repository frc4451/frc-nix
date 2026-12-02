{
  buildBinTool,
  allwpilibSources,
  frc-nix-maintainers,
}:

buildBinTool {
  pname = "glass";

  humanName = "Glass";

  artifactHashes = {
    linuxarm64 = "sha256-Gk7Vzj1JoPtOxZGdqUCizZhFStKqFW0I77+c3W4KxL4=";
    linuxx86-64 = "sha256-CklRp+LYVb8s02sSzaswHWASXZ+5M0vzbwCKx32o3Ak=";
    osxuniversal = "sha256-yBMBFiA9Z0t34xpKt5AVaQOv1hosEd7s7KvL5r4UubI=";
  };

  iconPng = "${allwpilibSources}/glass/src/app/native/resources/glass-512.png";

  meta = {
    description = "A dashboard and data visualization tool for FRC robots";
    maintainers = with frc-nix-maintainers; [ taciturnaxolotl ];
  };
}
