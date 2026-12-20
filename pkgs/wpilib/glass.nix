{
  buildBinTool,
  allwpilibSources,
  frc-nix-maintainers,
}:

buildBinTool {
  pname = "glass";

  humanName = "Glass";

  artifactHashes = {
    linuxarm64 = "sha256-F5CR17EjTJG5423EcZnwj4yuT6qKvUOYX8HATntaI68=";
    linuxx86-64 = "sha256-Vb6J7GbWhsr924t0ae9uKVfbu2mUnnMygF2tChrRLlQ=";
    osxuniversal = "sha256-X7h962h2YynFEyJ34+ktAYIKkPBcGcMR1ytxJr6tzOg=";
  };

  iconPng = "${allwpilibSources}/glass/src/app/native/resources/glass-512.png";

  meta = {
    description = "A dashboard and data visualization tool for FRC robots";
    maintainers = with frc-nix-maintainers; [ taciturnaxolotl ];
  };
}
