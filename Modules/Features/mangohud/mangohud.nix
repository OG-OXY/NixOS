{
  ...
}:
{
  flake.homeModules.mangohud = { config, ... }:
  {
    xdg.configFile = {
      "MangoHud/MangoHud.conf".source = config.lib.file.mkOutOfStoreSymlink ./config;
    };
  };
  flake.nixosModules.mangohud = { pkgs, ... }:
  {
    environment.systemPackages = [ pkgs.mangohud ];
  };
}
