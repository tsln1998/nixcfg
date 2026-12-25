{
  inputs,
  config,
  tools,
  ...
}:
{
  imports = [
    inputs.home-manager.nixosModules.home-manager
  ]
  ++ tools.parent ./.
  ++ tools.files ./.;

  users.users.tsln = {
    isNormalUser = true;
    linger = true;
    extraGroups = builtins.filter (g: builtins.hasAttr g config.users.groups) [
      "wheel"
      "docker"
      "podman"
      "networkmanager"
    ];
    hashedPassword = "$y$j9T$7ZDX/Kx5J2vtL9GZV7q0s.$SM.SCMBXk7MCgfpRF5omWWOYPPeRq0qeaarLLNEBn5A";
  };
}
