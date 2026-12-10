{ inputs, lib, ... }:
final: prev:
let
  pkgs' = inputs.vscode.overlays.default final prev;
in
{
  vscode-extensions = prev.vscode-extensions // {
    openfga = lib.attrsets.unionOfDisjoint (prev.vscode-extensions.openfga or { }) {
      inherit (pkgs'.vscode-marketplace-release.openfga) openfga-vscode;
    };
    bufbuild = lib.attrsets.unionOfDisjoint (prev.vscode-extensions.bufbuild or { }) {
      inherit (pkgs'.vscode-marketplace-release.bufbuild) vscode-buf;
    };
    ms-python = lib.attrsets.unionOfDisjoint (prev.vscode-extensions.ms-python or { }) {
      inherit (pkgs'.vscode-marketplace-release.ms-python) autopep8;
    };
  };
}
