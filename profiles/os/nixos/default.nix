{
  inputs,
  lib,
  outputs,
  tools,
  ...
}:
{
  imports = [
    inputs.disko.nixosModules.disko
    inputs.agenix.nixosModules.default
    inputs.catppuccin.nixosModules.catppuccin
    inputs.impermanence.nixosModules.impermanence
    outputs.nixosModules.default
  ]
  ++ tools.parent ./.
  ++ tools.files ./.;

  programs.nano.enable = lib.mkDefault false;

  programs.nix-ld = {
    enable = true;
  };

  documentation.nixos = {
    enable = false;
  };
}
