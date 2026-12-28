{ tools, ... }:
{
  imports =
    map tools.relative [
      "profiles/os/darwin/desktop/quartz"
      "profiles/os/darwin/display/loginwindow"
      "profiles/os/darwin/i18n/timezone/HongKong"

      "profiles/os/darwin/kernel/power"
      "profiles/os/darwin/kernel/software"
      "profiles/os/darwin/kernel/startup"

      "profiles/os/darwin/security/sudo"
      "profiles/os/darwin/themes/catppuccin"

      "profiles/user/tsln/darwin"
    ]
    ++ tools.scan ./.;

  system.stateVersion = 7;
}
