{
  ...
}:
{
  flake.nixosModules.xserver = { ... }:
  {
    services.xserver = {
      enable = true;
      extraConfig = ''
        Section "ServerFlags"
          Option "AutoAddGPU" "true"
        EndSection
      
        Section "Device"
          Identifier "GTX1070"
          Driver "nvidia"
          BusID "PCI:1:0:0"
        EndSection
      '';
    };
  };
}
