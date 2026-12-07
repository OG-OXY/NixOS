{
  ...
}:
{
  flake.homeModules.noctalia = { ... }:
  {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      settings = ./noctalia.toml;
    };
  };
}
