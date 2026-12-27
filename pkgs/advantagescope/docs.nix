{
  buildNpmPackage,
  src,
  pname,
  version,
  ...
}:
buildNpmPackage (finalAttrs: {
  pname = pname + "-docs";
  inherit version src;

  sourceRoot = "${finalAttrs.src.name}/docs";
  npmDepsHash = "sha256-vJBMxm6wQt1VJx/27N3M4pe1bX3PtWszxr33qFQMGeM=";

  buildPhase = ''
    npm run build-embed
  '';

  installPhase = ''
    cp -r ./build $out
  '';
})
