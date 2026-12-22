#config.nix
{
  ...
}:
{
  flake.nixosModules.steam = { pkgs, ... }:
  let
    Steam = pkgs.steam.override {
      extraArgs = "-silent";
    };
  in
  {
    programs.steam = {
      enable = true;
      package = Steam;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
      protontricks.enable = true;
      extraCompatPackages = [
        pkgs.proton-ge-bin
        pkgs.proton-cachyos-bin
        pkgs.proton-wineland-v3-bin
        pkgs.proton-wineland-wow64-bin
      ];
      gamescopeSession = {
        enable = true;
        args = [
          "-w" "1280"
          "-h" "720"
          "-W" "1920"
          "-H" "1080"
          "-r" "236"
          "-f"
          "-e"
          "--force-grab-cursor"
        ];
        env = {
          __GLX_VENDOR_LIBRARY_NAME = "nvidia";
          LIBVA_DRIVER_NAME = "nvidia";
          GBM_BACKEND = "nvidia-drm";
          NVD_BACKEND = "direct";
          EGL_ALLOW_UNSUPPORTED_EXTENSIONS = "1";
          __GL_SHADER_DISK_CACHE = "1";
          __GL_SHADER_DISK_CACHE_SKIP_CLEANUP = "1";
          __GL_SHADER_DISK_CACHE_PATH = "$HOME/.cache/nvidia";
          MESA_SHADER_CACHE_DIR = "$HOME/.cache/mesa";
          PROTON_ENABLE_NVAPI = "1";
          PROTON_NO_NTSYNC = "1";
          DXVK_FILTER_DEVICE_NAME = "NVIDIA GeForce GTX 1070";
          DXVK_STATE_CACHE_PATH = "$HOME/.cache/dxvk";
          DXVK_SHADER_CACHE_PATH = "$HOME/.cache/dxvk";
          VKD3D_CONFIG = "no_upload_hvv";
          VKD3D_SHADER_CACHE_PATH = "$HOME/.cache/vkd3d";
          STEAM_EXTRA_COMPAT_TOOLS_PATHS = "$HOME/.steam/root/compatibilitytools.d";
        };
        steamArgs = [
        ];
      };
    };
  };
  # flake.homeModules.steam = { config, ... }:
  # {
  #   home.file."Games/arma-reforger-servers/profile/addons".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/.local/share/Steam/steamapps/compatdata/1874880/pfx/drive_c/users/steamuser/Documents/My Games/ArmaReforger/addons";
  # };
}
