{
  ...
}:
{
  flake.nixosModules.services = { ... }:
  {
    services.zram-generator = {
      enable = true;
      settings = {
        zram0 = {
          compression-algorithm = "lz4";
          zram-size = 16384;
        };
      };
    };
  };
}
