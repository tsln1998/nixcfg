{ tools, ... }:
{
  imports = tools.parent ./. ++ tools.files ./.;

  system.defaults.loginwindow = {
    # 在 macOS 登录窗口显示自定义提示文字。
    LoginwindowText = "😛";

    # 不允许访客账户登录。
    GuestEnabled = false;
    # 禁止在用户名处输入 >console 进入控制台登录。
    DisableConsoleAccess = true;

    # 在登录窗口显示并允许使用“重新启动”按钮。
    RestartDisabled = false;
    # 有用户登录时仍允许执行重新启动。
    RestartDisabledWhileLoggedIn = false;
    # 在登录窗口显示并允许使用“关机”按钮。
    ShutDownDisabled = false;
    # 有用户登录时仍允许执行关机。
    ShutDownDisabledWhileLoggedIn = false;
  };
}
