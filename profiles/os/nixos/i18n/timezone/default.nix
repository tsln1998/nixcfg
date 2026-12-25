{ lib, tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  networking.timeServers = lib.mkDefault [
    "pool.ntp.org"

    "ntp.aliyun.com"
    "ntp.tencent.com"

    "time.apple.com"
    "time.windows.com"
  ];
}
