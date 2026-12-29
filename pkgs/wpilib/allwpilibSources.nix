{
  fetchFromGitHub,
}:
fetchFromGitHub rec {
  passthru = {
    branch = "release";
    version = "2027.1-1.0-beta";
  };

  owner = "wpilibsuite";
  repo = "allwpilib";
  rev = "v${passthru.version}";
  hash = "sha256-4huHkVMt7MYGr4M2tKPHH4l0Q28eUiDTZ7VKtiileHc=";
}
