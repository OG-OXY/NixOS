{
  ...
}:
{
  flake.nixosModules.sillytavern = { pkgs, lib, ... }:
  let
    # cfg = config.services.sillytavern;
  in
  {
    services = {
      sillytavern = {
        enable = true;
        package = pkgs.sillytavern;
        configFile = "/var/lib/SillyTavern/config.yaml";
      };
      comfyui = {
        enable = true;
        gpuSupport = "cuda";  # Enable NVIDIA GPU acceleration (recommended for most users)
        cudaCapabilities = [ "6.1" ];
        enableManager = true;  # Enable the built-in ComfyUI Manager
        port = 8188;
        listenAddress = "127.0.0.1";  # Use "0.0.0.0" for network access
        dataDir = "/var/lib/comfyui";
        openFirewall = false;
        extraArgs = [
          "--lowvram"
          "--disable-auto-launch"
          "--enable-cors-header"
          "http://127.0.0.1:8000"
        ];
      };
    };
    systemd.services = {
      sillytavern.wantedBy = lib.mkForce [ ];
      comfyui.wantedBy = lib.mkForce [ ];
    };
  };
}
