{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  system.defaults.SoftwareUpdate = {
    # 不自动安装 macOS 系统更新，由用户手动决定更新时间。
    AutomaticallyInstallMacOSUpdates = false;
  };
}
