{
  ...
}:
{
  flake.homeModules.guvcview = { config, ... }:
  {
    xdg.configFile = {
      "guvcview2/video0".source = config.lib.file.mkOutOfStoreSymlink ./video0;
      "guvcview2/default.gpfl".source = config.lib.file.mkOutOfStoreSymlink ./default.gpfl;
    };
  };
  flake.nixosModules.guvcview = { pkgs, ... }:
  {
    environment.systemPackages = [ pkgs.guvcview ];
  };
}
