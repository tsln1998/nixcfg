{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/os/darwin"

      "profiles/os/__base__/i18n"
      "profiles/os/__base__/themes/catppuccin"

      "profiles/os/darwin/desktop/quartz"
      "profiles/os/darwin/display/loginwindow"

      "profiles/os/darwin/kernel/power"
      "profiles/os/darwin/kernel/software"
      "profiles/os/darwin/kernel/startup"

      "profiles/os/darwin/security/sudo"

      "profiles/user/tsln/darwin"
    ]
    ++ tools.scan ./.;

  system.stateVersion = 7;
}
