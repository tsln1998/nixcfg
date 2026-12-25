{
  config,
  lib,
  pkgs,
  tools,
  ...
}:
let
  inherit (tools) relative;
  inherit (config.age) secrets;
  inherit (config.networking) hostName;

  name = "magpie";
  workdir = "/var/lib/magpie";
in
{
  imports = tools.parent ./. ++ tools.files ./.;

  # Secrets
  age.secrets."hosts/${hostName}/${name}/config.env" = {
    file = relative "secrets/hosts/${hostName}/${name}/config.env.age";
    mode = "0644";
  };

  # Magpie work directory
  systemd.tmpfiles.rules = [
    "d ${workdir} 0755 root root -"
  ];

  # Magpie service configuration
  virtualisation.oci-containers.containers.${name} = {
    image = pkgs.registry.magpie.ref;

    serviceName = name;

    environment = {
      TZ = "Asia/Shanghai";
    };

    volumes = [
      "${workdir}:/config"
    ];

    cmd = [
      "web"
      "--gateway"
      "--no-open"
    ];

    environmentFiles = [
      secrets."hosts/${hostName}/${name}/config.env".path
    ];

    extraOptions = [
      "--network=host"
    ];
  };

  systemd.services.${name} = {
    restartTriggers = [
      secrets."hosts/${hostName}/${name}/config.env".file
    ];
  };

  systemd.services."${name}-update" = {
    description = "Update the ${name} container image";
    wants = [ "${name}.service" ];
    after = [ "${name}.service" ];

    serviceConfig = {
      Type = "oneshot";
      ExecStart = lib.getExe (
        pkgs.writeShellApplication {
          name = "${name}-update";
          runtimeInputs = [
            config.virtualisation.podman.package
            config.systemd.package
          ];
          text = ''
            podman pull ${pkgs.registry.magpie.ref}
            systemctl restart ${name}.service
          '';
        }
      );
    };
  };

  systemd.timers."${name}-update" = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnCalendar = "*-*-* 05:00:00";
      Persistent = true;
      Unit = "${name}-update.service";
    };
  };
}
