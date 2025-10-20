# rust-windows-gnu-helper-flake

A tiny Nix flake that adds the single env fix Rust needs for pthreads when targeting `x86_64-pc-windows-gnu`.

## What it provides

- `lib.winGnuEnv pkgs`: returns the env set to merge into any shell (merge with `//`).
- `lib.winGnuPackages pkgs`: returns the package list to append (e.g. MinGW toolchain).

## Use in another flake

Add as input and merge its env into your shell. Examples use flake-utils. The merge happens at the end (commented).

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    helper.url = "github:Sewer56/rust-windows-gnu-helper-flake";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
    helper,
    ...
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = import nixpkgs {inherit system;};
      in {
        devShells.default = pkgs.mkShell (
          {
            packages =
              [
                # your existing Rust toolchain/packages

                # MERGE: append MinGW toolchain for Windows GNU target
              ]
              ++ (helper.lib.winGnuPackages pkgs);
          }
          # MERGE: add pthreads fix to env at the end
          // (helper.lib.winGnuEnv pkgs)
        );
      }
    );
}
```

## Integrate with devenv (devenv.yaml)

Use devenv.yaml additional inputs and merge in devenv.nix.

```yaml
# devenv.yaml
inputs:
  nixpkgs:
    url: github:cachix/devenv-nixpkgs/rolling
  helper:
    url: github:Sewer56/rust-windows-gnu-helper-flake
```

```nix
# devenv.nix (merge at the end)
{
  pkgs,
  inputs,
  ...
}: {
  packages =
    [
      # your packages...
    ]
    ++ (inputs.helper.lib.winGnuPackages pkgs);

  env =
    {
      # your env...
      RUST_LOG = "debug";
    }
    # MERGE: add pthreads fix to env at the end
    // inputs.helper.lib.winGnuEnv pkgs;
}
```

## Tests

Test examples are available in the `tests/` directory:

### flake-utils example
```bash
cd tests/flake-utils-example
nix develop
```

### devenv example
```bash
cd tests/devenv-example
devenv shell
```

## Notes

- Keep your Rust toolchain as you prefer (rustup, nixpkgs packages, etc.).
- Add `pkgs.wine` to your own shell if you want to run Windows binaries.
