{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  system.startup = {
    # 关闭 Mac 开机时播放的启动提示音。
    chime = false;
  };
}
