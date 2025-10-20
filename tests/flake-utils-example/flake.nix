{
  description = "Test flake-utils integration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    helper.url = "path:../..";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
    helper,
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = import nixpkgs {inherit system;};
      in {
        devShells.default = pkgs.mkShell (
          {
            packages = [] ++ (helper.lib.winGnuPackages pkgs);
          }
          // (helper.lib.winGnuEnv pkgs)
        );
      }
    );
}
