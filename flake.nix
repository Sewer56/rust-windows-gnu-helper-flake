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
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = nixpkgs.legacyPackages.${system};
        mingwW64 = pkgs.pkgsCross.mingwW64;
        mingw32 = pkgs.pkgsCross.mingw32;
      in {
        # Minimal API: env to merge into any shell
        lib.winGnuEnv = {
          CARGO_TARGET_X86_64_PC_WINDOWS_GNU_RUSTFLAGS = "-L native=${mingwW64.windows.pthreads}/lib";
          CARGO_TARGET_I686_PC_WINDOWS_GNU_RUSTFLAGS = "-L native=${mingw32.windows.mcfgthreads}/lib -L native=${mingw32.windows.pthreads}/lib -l mcfgthread -l gcc_eh";
        };

        # Minimal API: packages to append for Windows GNU target
        lib.winGnuPackages = [mingwW64.stdenv.cc mingw32.stdenv.cc];
      }
    );
}
