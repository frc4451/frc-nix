let
  removedWPILibPackage =
    year: name:
    throw "${name} was removed from WPILib in ${toString year}. If you still need to use it, please use the `season/${toString (year - 1)}` branch of https://github.com/frc4451/frc-nix";
in
rec {
  # Removed package aliases

  wpilib = {
    pathweaver = removedWPILibPackage 2027 "PathWeaver"; # Added 2026-12-02
    roborioteamnumbersetter = removedWPILibPackage 2027 "roboRIOTeamNumberSetter"; # Added 2026-12-02
    robotbuilder = removedWPILibPackage 2027 "RobotBuilder"; # Added 2026-12-02
    shuffleboard = removedWPILibPackage 2027 "Shuffleboard"; # Added 2026-12-02
    smartdashboard = removedWPILibPackage 2027 "SmartDashboard"; # Added 2026-12-02
    wpilib-utility = removedWPILibPackage 2027 "WPILib VSCode Utility"; # Added 2026-12-02
  };

  inherit (wpilib)
    pathweaver
    roborioteamnumbersetter
    robotbuilder
    shuffleboard
    smartdashboard
    wpilib-utility
    ;
}
