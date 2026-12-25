{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  programs.zed-editor = {
    extensions = [ "nix" ];
    userSettings = {
      languages = {
        Nix = {
          format_on_save = "on";
          language_servers = [
            "nixd"
          ];
        };
      };
    };
  };
}
