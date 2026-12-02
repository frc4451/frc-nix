{
  buildBinTool,
  allwpilibSources,
  frc-nix-maintainers,
}:

buildBinTool {
  pname = "sysid";

  humanName = "SysId";

  artifactHashes = {
    linuxarm64 = "sha256-27NEUd3XoBVnWXdjOz/oAaIQz+00wR3aNrFB5yx6lz4=";
    linuxx86-64 = "sha256-Urm/oS5QsUnZE35AHz2ZPMw+2ewnaP8002sZCOwURhY=";
    osxuniversal = "sha256-ykfvFerA9zD5dT7Q58d7/U7HlY9Ofs6mh2BxkvVDIgY=";
  };

  iconPng = "${allwpilibSources}/tools/sysid/src/main/native/resources/sysid-512.png";

  meta = {
    description = "A tool for performing system identification on FRC robots";
    maintainers = with frc-nix-maintainers; [ taciturnaxolotl ];
  };
}
