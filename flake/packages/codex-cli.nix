{inputs, ...}: {
  perSystem = {
    system,
    pkgs,
    lib,
    ...
  }: let
    codex-cli = inputs.codex-cli.packages.${system}.default or null;
  in {
    packages = lib.optionalAttrs (codex-cli != null) {
      codex-cli = codex-cli.override {
        libz = pkgs.zlib;
      };
    };
  };
}
