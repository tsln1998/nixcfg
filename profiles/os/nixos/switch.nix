{ config, lib, ... }:
{
  # Block live switches across NixOS releases or systemd major versions.
  system.switch = {
    enable = true;
    inhibitors = {
      release = config.system.nixos.release;
      systemd = lib.versions.major config.systemd.package.version;
    };
  };
}
