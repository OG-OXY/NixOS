{
  ...
}:
{
  flake.nixosModules.sessionVariables = { pkgs, ... }:
  let
    ladspaDirs = [
      "${pkgs.rnnoise-plugin}/lib/ladspa"
      "${pkgs.ladspaPlugins}/lib/ladspa"
    ];
  in
  {
    environment = {
      shells = [ 
        pkgs.fish
        pkgs.nushell
      ];
      variables = {
        EDITOR = "hx";
        VISUAL = "hx";
        LADSPA_PATH = builtins.concatStringsSep ":" ladspaDirs;
        FREI0R_PATH = "${pkgs.frei0r}/lib/frei0r-1";
      };
      sessionVariables = {
        # Wayland
        XDG_CURRENT_DESKTOP = "niri:GNOME";
        XDG_SESSION_TYPE = "wayland";
        NIXOS_OZONE_WL = "1";
        ELECTRON_OZONE_PLATFORM_HINT = "auto";

        # Tool Backends
        GDK_BACKEND = "wayland,x11";
        QT_QPA_PLATFORM = "wayland;xcb";
        CLUTTER_BACKEND = "wayland";

        # NVIDIA
        AQ_DRM_DEVICES = "/dev/dri/by-path/pci-0000:01:00.0-card";
        LIBVA_DRIVER_NAME = "nvidia";
        GBM_BACKEND = "nvidia-drm";
        NVD_BACKEND = "direct";
        EGL_ALLOW_UNSUPPORTED_EXTENSIONS = "1";
        __NV_PRIME_RENDER_OFFLOAD = "0";
        __GLX_VENDOR_LIBRARY_NAME = "nvidia";
        __GL_SHADER_DISK_CACHE = "1";
        __GL_SHADER_DISK_CACHE_SKIP_CLEANUP = "1";
        __GL_SHADER_DISK_CACHE_PATH = "$HOME/.cache/nvidia";

        #Mesa
        MESA_SHADER_CACHE_DIR = "$HOME/.cache/mesa";

        # Proton
        PROTON_NO_NTSYNC = "1";
        PROTON_ENABLE_NVAPI = "1";
        STEAM_EXTRA_COMPAT_TOOLS_PATHS = "$HOME/.steam/root/compatibilitytools.d";

        # DXVK DX8-11 Vulkan Translation Layer (DirectX 8-11)
        DXVK_FILTER_DEVICE_NAME = "NVIDIA GeForce GTX 1070";
        DXVK_STATE_CACHE_PATH = "$HOME/.cache/dxvk";
        DXVK_SHADER_CACHE_PATH = "$HOME/.cache/dxvk";

        # VKD3D DX12 Vulkan Translation Layer (DirectX 12)
        VKD3D_CONFIG = "no_upload_hvv";
        VKD3D_SHADER_CACHE_PATH = "$HOME/.cache/vkd3d";

        # Gaming Debug
        PROTON_LOG = "1";
        DXVK_LOG_LEVEL = "warn";
        VKD3D_DEBUG = "warn";
        VKD3D_LOG_FILE = "$HOME/.tmp/vkd3d.log";

        # Misc
        # MANGOHUD = "1";
        # MANGOHUD_CONFIG = "fps_limit=90";

        # SSH & AI
        SSH_AUTH_SOCK = "/home/ty/.bitwarden-ssh-agent.sock";
        OPENAI_HOST= "http://127.0.0.1:8012";
        OPENAI_BASE_PATH= "/v1/chat/completions";
        OPENAI_API_KEY= "not-needed";
        ANTHROPIC_API_KEY = "local";
        ANTHROPIC_BASE_URL = "http://127.0.0.1:11434";
        ANTHROPIC_DEFAULT_SONNET_MODEL = "qwen-32b";
        ANTHROPIC_DEFAULT_OPUS_MODEL = "qwen2.5-coder";
        ANTHROPIC_DEFAULT_HAIKU_MODEL = "qwen2.5-coder";
        OLLAMA_CONTEXT_LENGTH = "32768";
        CLAUDE_CODE_ATTRIBUTION_HEADER = "0";
        CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC = "1";

        # Node / Network
        NODE_OPTIONS = "--dns-result-order=ipv4first";
      };
    };
  };
}
# Disabled
# EGL_PLATFORM = "wayland";
# SDL_VIDEO_DRIVER = "wayland,x11";
# PROTON_ENABLE_WAYLAND = "1";
