{
  buildBinTool,
  allwpilibSources,
  frc-nix-maintainers,
}:

buildBinTool {
  pname = "sysid";

  humanName = "SysId";

  artifactHashes = {
    linuxarm64 = "sha256-fwQ6XqeoILrKduFYKq7J1pQYVLkGFcgHhxIGKwkPojk=";
    linuxx86-64 = "sha256-WqF2lCbqkBflseG+GzClSr9D4TgCPQSUEd/3cxyH2bs=";
    osxuniversal = "sha256-hn+R9KKQSJlgo20t2AZL/MZ/AmYovc+fPx9oQVfHexk=";
  };

  iconPng = "${allwpilibSources}/tools/sysid/src/main/native/resources/sysid-512.png";

  meta = {
    description = "A tool for performing system identification on FRC robots";
    maintainers = with frc-nix-maintainers; [ taciturnaxolotl ];
  };
}
