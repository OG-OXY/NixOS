#config.nix
{
  ...
}:
{
  flake.nixosModules.config = { pkgs, lib, self, ... }:
  {
    programs = {
      direnv = {
        enable = true;
        nix-direnv.enable = true;
        enableFishIntegration = true;
        enableNushellIntegration = true;
      };
      gamemode = {
        enable = true;
        enableRenice = true;
        settings = {
          general = {
            renice = 20;
          };
          gpu = {
            apply_gpu_optimisations = "accept-responsibility";
            gpu_device = "NVIDIA";
            nv_powermode = "prefer-maximum-performance";
          };
          custom = {
            start = "${pkgs.libnotify}/bin/notify-send 'GameMode started'";
            end = "${pkgs.libnotify}/bin/notify-send 'GameMode ended'";
          };
        };
      };
      obs-studio = {
        enable = true;
        plugins =
          let
            obs = pkgs.obs-studio-plugins;
          in
          [
            obs.wlrobs # Wayland direct screen capture (fallback for wl roots)
            obs.obs-pipewire-audio-capture # Direct PipeWire application audio routing
            obs.obs-vkcapture # Vulkan/OpenGL game capture hook
            obs.obs-gstreamer # GStreamer pipeline support
            obs.obs-vaapi # Hardware encoding support (AMD/Intel)
          ];
      };
      nix-index-database.comma.enable = true;
      gpu-screen-recorder.enable = true;
      virt-manager.enable = true;
      # ydotool.enable = true;
      nano.enable = false;
    };

    hardware = {
      uinput.enable = true;
      i2c.enable = true;
      keyboard.qmk.enable = true;
      bluetooth = {
        enable = true;
        powerOnBoot = true;
        settings.General.Experimental = true;
      };
    };
    powerManagement.cpuFreqGovernor = "performance";

    # Origin NixOS install version, NEVER CHANGE.
    system = {
      stateVersion = "26.05";
      configurationRevision = lib.mkIf (self ? rev) self.rev;
      systemBuilderCommands = ''
        ln -s ${self} $out/src
      '';
    };
  };
}
# Old Code
#VK_DRIVER_FILES = "/run/opengl-driver/share/vulkan/implicit_layer.d/nvidia_icd.x86_64.json";
#AQ_DRM_DEVICES = "/dev/dri/by-path/pci-0000:01:00.0-card";
# Gamescope Session Args
# "--mangoapp"
#"-fs" # Enable True Fullscreen
#"--rt" # Real-time process scheduling for lower latency
#"--prefer-vk-device" "10de:1b81" # For Specifying DXVK Device By PCI
