{
  description = "Nix packages for the FIRST Robotics Competition, maintained by team 4451 (originally created by 3636).";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    nix-github-actions = {
      url = "github:nix-community/nix-github-actions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nix-github-actions,
    }:
    let
      inherit (nixpkgs) lib;

      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "armv7l-linux"
        "armv6l-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forEachPkgs = f: lib.genAttrs supportedSystems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      githubActions = nix-github-actions.lib.mkGithubMatrix {
        checks = lib.getAttrs [ "x86_64-linux" ] self.packages;
      };

      overlays.default = import ./overlay.nix;

      lib.frc-nix-maintainers = import ./lib/frc-nix-maintainers.nix { inherit lib; };

      legacyPackages = forEachPkgs (pkgs: import ./default.nix { inherit pkgs; });
      packages = forEachPkgs (
        pkgs:
        pkgs.lib.filterAttrs (_: v: pkgs.lib.isDerivation v) (
          let
            all = self.legacyPackages.${pkgs.stdenv.hostPlatform.system};
            packages = removeAttrs all (builtins.attrNames (import ./aliases.nix));
            wpilib = removeAttrs all.wpilib (builtins.attrNames (import ./aliases.nix).wpilib);
          in
          packages // wpilib
        )
      );

      formatter = forEachPkgs (pkgs: pkgs.nixfmt-tree);

      devShells = forEachPkgs (pkgs: {
        default = pkgs.mkShell {
          name = "frc-nix";
          packages = [
            self.packages.${pkgs.stdenv.hostPlatform.system}.frc-nix-update
          ];
        };
      });
    };
}
