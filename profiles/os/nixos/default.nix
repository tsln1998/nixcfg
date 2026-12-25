{
  config,
  inputs,
  outputs,
  lib,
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

  # Support prebuilt binaries that expect a conventional Linux dynamic linker.
  programs.nix-ld.enable = lib.mkDefault true;

  # Skip the local NixOS manual by default to keep the system closure smaller.
  documentation.nixos.enable = lib.mkDefault false;

  # Allow members of the wheel group to use trusted Nix daemon settings.
  nix.settings.trusted-users = [ "@wheel" ];

  nix.gc.dates = lib.mkDefault "daily";
  nix.gc.persistent = lib.mkDefault true;
  nix.gc.randomizedDelaySec = lib.mkDefault "15min";

  # Block live switches across NixOS releases or systemd major versions.
  system.switch.inhibitors.release = config.system.nixos.release;
  system.switch.inhibitors.systemd = lib.versions.major config.systemd.package.version;
}
