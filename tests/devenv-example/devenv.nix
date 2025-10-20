{
  pkgs,
  inputs,
  ...
}: {
  packages = [] ++ (inputs.helper.lib.winGnuPackages pkgs);

  env =
    {
      RUST_LOG = "debug";
    }
    // inputs.helper.lib.winGnuEnv pkgs;
}
