{ pkgs, ... }:
{
  services.podman = {
    enable = true;
    package = pkgs.podman;
    settings = {
      registries = {
        search = [
          "docker.io"
        ];
      };
    };
  };

  home.packages = [
    pkgs.podman-compose
  ];

  systemd = {
    user = {
      services = {
        podman-resource-prune = {
          Unit = {
            Description = "Podman Rootless Storage and Resource Prune Service";
            Documentation = [ "man:podman-system-prune(1)" ];
          };
          Service = {
            Type = "oneshot";
            ExecStart = "${pkgs.podman}/bin/podman system prune --all --volumes --force";
            StandardOutput = "journal";
            StandardError = "journal";
          };
        };
      };

      timers = {
        podman-resource-prune = {
          Unit = {
            Description = "Periodic Podman Resource Prune Timer";
          };
          Timer = {
            OnCalendar = "Sun *-*-* 03:30:00";
            Persistent = true;
            RandomizedDelaySec = "15m";
          };
          Install = {
            WantedBy = [ "timers.target" ];
          };
        };
      };
    };
  };
}
