{
  description = "rust-windows-gnu-helper-flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (_system: {})
    // {
      # Minimal API: env to merge into any shell
      lib.winGnuEnv = pkgs: {
        CARGO_TARGET_X86_64_PC_WINDOWS_GNU_RUSTFLAGS = "-L native=${pkgs.pkgsCross.mingwW64.windows.pthreads}/lib";
      };

      # Minimal API: packages to append for Windows GNU target
      lib.winGnuPackages = pkgs: [pkgs.pkgsCross.mingwW64.stdenv.cc];
    };
}
