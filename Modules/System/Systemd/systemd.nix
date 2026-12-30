{
  ...
}:
{
  flake.nixosModules.systemd = { pkgs, ... }:
  {
    systemd = {
      oomd = {
        enable = true;
        enableRootSlice = true;
        enableSystemSlice = true;
        enableUserSlices = true;
      };
      targets = {
        sleep.enable = false;
        suspend.enable = false;
        hibernate.enable = false;
        hybrid-sleep.enable = false;
      };
      services = {
        NetworkManager-wait-online.enable = true;
      };
      user = {
        # slices = {
        #   disposable = {
        #     description = "Disposable apps (Zen Browser, Vesktop) killed first";
        #     sliceConfig = {
        #       ManagedOOMMemoryPressure = "kill";
        #       ManagedOOMMemoryPressureLimit = "50%";
        #       MemoryHigh = "6G";
        #       MemoryMax = "8G";
        #     };
        #   };
        #   core = {
        #     description = "Protected terminal and herdr multiplexer";
        #     sliceConfig = {
        #       MemoryMin = "512M";
        #       MemoryLow = "1G";
        #       CPUWeight = 150;
        #     };
        #   };
        #   games = {
        #     description = "High-priority protected gaming slice";
        #     sliceConfig = {
        #       MemoryLow = "4G";
        #       CPUWeight = 200;
        #       IOWeight = 200;
        #     };
        #   };
        # };
        services = {
          # Injects SOPS Keys Into Environment On Boot.
          sops-import = {
            enable = true;
            description = "Import SOPS-Rendered Environment Variables Into User Session";
            wantedBy = [ "graphical-session.target" "default.target" ];
            after = [ "sops-nix.service" ];
            serviceConfig = {
              Type = "oneshot";
              RemainAfterExit = true;
              ExecStart = pkgs.writeShellScript "sops-import-script" ''
                if [ -f /run/secrets/rendered/SECRETS.env ]; then
                  set -a
                  source /run/secrets/rendered/SECRETS.env
                  set +a
                  ${pkgs.systemd}/bin/systemctl --user import-environment $(${pkgs.coreutils}/bin/cut -d= -f1 /run/secrets/rendered/SECRETS.env)
                  ${pkgs.dbus}/bin/dbus-update-activation-environment --systemd --all
                fi
              '';
            };
          };
        };
      };
    };
  };
}
#settings.Manager = {
#  "XDG_CURRENT_DESKTOP" = "niri:GNOME";
#  "XDG_SESSION_TYPE" = "wayland";
#  "NIXOS_OZONE_WL" = "1";
#};
# noctalia = {
#   enable = true;
#   description = "Noctalia Bar Daemon";
#   wantedBy = [ "graphical-session.target" ];
#   wants = [ "graphical-session.target" ];
#   after = [ "graphical-session.target" "dbus.socket" ];
#   requires = [ "dbus.socket" ];
#   serviceConfig = {
#     Type = "simple";
#     ExecStart = "${pkgs.noctalia}/bin/noctalia";
#     Restart = "on-failure";
#     RestartSec = 1;
#     TimeoutStopSec = 10;
#     Environment = "PATH=/run/current-system/sw/bin:/etc/profiles/per-user/%u/bin";
#   };
# };
#};# Works For Sure, Original Service For Hyprland.
#waybar = {
#  unitConfig = {
#    After = [ "graphical-session.target" ];
#    Requires = [ "dbus.socket" ];
#  };
#  serviceConfig = {
#    ExecStartPre = "${pkgs.glib}/bin/gdbus wait --system net.hadess.PowerProfiles";
#  };
#};
