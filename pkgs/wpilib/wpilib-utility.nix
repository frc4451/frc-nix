{
  stdenv,
  lib,
  frc-nix-maintainers,
  fetchurl,
  autoPatchelfHook,
  makeBinaryWrapper,
  wrapGAppsHook3,
  ffmpeg,
  mesa,
  nss,
  systemd,
  wayland,
  xdg-utils,
}:
stdenv.mkDerivation rec {
  pname = "wpilib-utility";
  version = "2026.2.1";

  src = fetchurl {
    url = "https://github.com/wpilibsuite/vscode-wpilib/releases/download/v${version}/wpilibutility-linux.tar.gz";
    hash = "sha256-EmlC8zMu37A56pqTLBhqjNCtWMRmpm0c2uQTUkCbM4w=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    makeBinaryWrapper
    wrapGAppsHook3
  ];

  buildInputs = [
    ffmpeg
    mesa # for libgbm
    nss
    systemd
    wayland
  ];

  sourceRoot = ".";
  unpackCmd = "tar xzf \"$src\"";

  installPhase = ''
    runHook preInstall

    # make the needed directories
    mkdir -p "$out"/bin
    mkdir -p "$out"/opt/wpilib-utility

    # copy over program files
    cp -r ./* "$out"/opt/wpilib-utility

    chmod +x "$out"/opt/wpilib-utility/wpilibutility

    makeBinaryWrapper "$out"/opt/wpilib-utility/wpilibutility "$out"/bin/${pname} \
      --add-flags --disable-gpu-sandbox \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" \
      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \

    runHook postInstall
  '';

  meta = with lib; {
    mainProgram = "wpilib-utility";
    description = "WPILib VSCode Utility (Standalone)";
    homepage = "https://github.com/wpilibsuite/vscode-wpilib/tree/main/wpilib-utility-standalone";
    license = licenses.bsd3;
    maintainers = with frc-nix-maintainers; [ taciturnaxolotl ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "armv7l-linux"
    ];
    # Added 2026-11-29
    problems.removal.message = "WPILib VSCode Utility will be removed from WPILib in 2027. If you still need to use it, please use the `season/2026` branch of https://github.com/frc4451/frc-nix";
  };
}
