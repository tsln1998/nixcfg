{
  lib,
  pkgs,
  config,
  tools,
  ...
}:
let
  inherit (config.home) homeDirectory;

  path = "${homeDirectory}/.cargo";
  toolchain = pkgs.fenix.stable.withComponents [
    "cargo"
    "rust-analyzer"
    "rust-src"
    "rust-std"
    "rustc"
    "rustfmt"
  ];
in
{
  imports = tools.parent ./. ++ tools.files ./.;

  home = {
    packages = [ toolchain ];

    sessionVariables = {
      # Store Cargo's configuration, cache, and installed binaries under ~/.cargo by default.
      CARGO_HOME = lib.mkDefault path;
      # Point rust-analyzer to the standard library sources for this toolchain.
      RUST_SRC_PATH = "${toolchain}/lib/rustlib/src/rust/library";
    };

    sessionPath = [
      "${path}/bin"
    ];
  };
}
