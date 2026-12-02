{
  fetchFromGitHub,
}:
fetchFromGitHub rec {
  passthru = {
    branch = "release";
    version = "2027.0.0-alpha-8";
  };

  owner = "wpilibsuite";
  repo = "allwpilib";
  rev = "v${passthru.version}";
  hash = "sha256-DkAO8uqCc5YmZ7MFeeQEf4EvhRtSvOSC51hfM1rHDJs=";
}
