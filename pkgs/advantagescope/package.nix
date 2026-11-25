{
  lib,
  frc-nix-maintainers,
  buildNpmPackage,
  fetchFromGitHub,
  emscripten,
  electron,
  libGL,
  makeWrapper,
  makeDesktopItem,
  copyDesktopItems,
  callPackage,
  isWPILibVersion ? false,
  stdenv,
  yt-dlp,
  autoPatchelfHook,
  at-spi2-atk,
  cups,
  cairo,
  gtk3,
  pango,
  libjpeg,
  libXcomposite,
  libXdamage,
  libXfixes,
  libXrandr,
  libgbm,
  expat,
  libpng,
  libxml2,
  libxkbcommon,
  libffi,
  systemdLibs,
  alsa-lib,
  pulseaudio,
  flac,
  libxslt,
  nspr,
  nss,
}:
let
  pname = "advantagescope";
  version = "27.0.0-beta-1";

  src = fetchFromGitHub {
    owner = "Mechanical-Advantage";
    repo = "AdvantageScope";
    tag = "v${version}";
    hash = "sha256-llBMcVBswT1m5xp2c8xmRiihce74aruoSbtYXZy5xBs=";
  };

  patches = [
    ./0001-change-build-targets.patch
    ./0001-fix-wasm-compile.patch
    ./0001-switch-tiny-popup-menu-to-patch-with-package-lock.json.patch
    ./0001-switch-youtube-dl-to-patch-with-package-lock.json.patch
    ./0002-use-yt-dlp-from-path.patch # https://github.com/Mechanical-Advantage/AdvantageScope/pull/460
    ./0002-include-distribution-marker.patch
  ];

  fetchersAtters = {
    inherit
      version
      npmDepsHash
      src
      pname
      patches
      ;
  };

  docs = callPackage ./docs.nix fetchersAtters;
  licenses = callPackage ./licenses.nix fetchersAtters;
  tesseract = callPackage ./tesseract-lang.nix fetchersAtters;
  npmDepsHash = "sha256-Yq5Vtx89FlKMWg0E7BiWiClf5l/q/gnbeUTVN7MXEYo=";

  system = stdenv.hostPlatform.system;

  finalOutDir =
    {
      "x86_64-linux" = "linux-unpacked";
      "aarch64-linux" = "linux-arm64-unpacked";
    }
    ."${system}" or (throw "Unsupported system: ${system}");
in
buildNpmPackage (finalAttrs: {
  inherit
    version
    npmDepsHash
    src
    pname
    patches
    ;

  makeCacheWritable = true;
  npmFlags = [ "--ignore-scripts" ];

  buildPhase = ''
    runHook preBuild

    export ASCOPE_DISTRIBUTION=${lib.optionalString isWPILibVersion "WPILIB"}
    cp ${licenses}/licenses.json ./src/

    npm run compile
    npm run wasm:compile

    cp -r ${docs} ./docs/build/
    cp ${tesseract}/eng.traineddata.gz ./
    cp -r ${electron.dist} electron-dist
    chmod -R u+w electron-dist
    npx electron-builder build -l -c.electronDist=electron-dist -c.electronVersion=${electron.version}

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    mkdir -p $out/share/${pname}
    cp -r ./dist/${finalOutDir}/. $out/share/${pname}

    install -Dm444 "${src}"/icons/app/app-icons-linux/512x512.png "$out"/share/pixmaps/${pname}.png

    runHook postInstall
  '';

  postFixup = ''
    makeWrapper $out/share/${pname}/advantagescope $out/bin/advantagescope \
    --prefix PATH : ${lib.makeBinPath [ yt-dlp ]} \
    --set LD_LIBRARY_PATH ${lib.makeLibraryPath [ libGL ]} \
    --append-flags "--no-sandbox"
  '';

  desktopItems = [
    (makeDesktopItem {
      desktopName = "AdvantageScope";
      name = pname;
      exec = "advantagescope";
      icon = pname;
      categories = [
        "Robotics"
        "Development"
      ];
      keywords = [
        "FRC"
        "Data"
        "Visualisation"
      ];
    })
  ];

  meta = {
    description = "AdvantageScope is a robot diagnostics, log review/analysis, and data visualization application for FIRST teams developed by Team 6328";
    homepage = "https://docs.advantagescope.org/";
    license = lib.licenses.bsd3;
    maintainers = with frc-nix-maintainers; [
      taciturnaxolotl
      me-it-is
      blaze-developer
    ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
  };

  nativeBuildInputs = [
    emscripten
    makeWrapper
    copyDesktopItems
    autoPatchelfHook
  ];

  buildInputs = [
    yt-dlp

    at-spi2-atk
    cups.lib
    cairo
    gtk3
    pango
    libjpeg
    libXcomposite
    libXdamage
    libXfixes
    libXrandr
    libgbm
    expat
    libpng
    libxml2
    libxkbcommon
    libffi
    systemdLibs
    alsa-lib
    pulseaudio
    flac
    libxslt
    nspr
    nss
  ];
})
