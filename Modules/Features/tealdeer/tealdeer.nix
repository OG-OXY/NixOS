{
  ...
}:
{
  flake.nixosModules.tealdeer = { pkgs, ... }:
  {
    environment.systemPackages = [ pkgs.tealdeer ];
  };
  flake.homeModules.tealdeer = { config, ... }:
  {
    xdg.configFile."tealdeer/config.toml".source = config.lib.file.mkOutOfStoreSymlink ./config.toml;
  };
}
