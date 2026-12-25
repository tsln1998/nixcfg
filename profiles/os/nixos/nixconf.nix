{
  nix = {
    settings.trusted-users = [ "@wheel" ];

    gc = {
      dates = "daily";
      persistent = true;
      randomizedDelaySec = "15min";
    };
  };
}
