{ lib, tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.git = {
    enable = true;

    settings = {
      user = {
        name = lib.mkDefault "Tsln";
        email = lib.mkDefault "tsln1998@gmail.com";
      };
      core = {
        autocrlf = lib.mkDefault "input";
        eol = lib.mkDefault "lf";
      };
      color = {
        ui = lib.mkDefault "auto";
      };
      init = {
        defaultBranch = "trunk";
      };
      pull = {
        rebase = lib.mkDefault true;
      };
      push = {
        autoSetupRemote = lib.mkDefault true;
      };
      fetch = {
        prune = lib.mkDefault true;
      };
      rebase = {
        autoStash = lib.mkDefault true;
      };
      url = lib.mkDefault {
        "ssh://git@codeup.aliyun.com/" = {
          insteadOf = "https://codeup.aliyun.com/";
        };
      };
    };
  };
}
