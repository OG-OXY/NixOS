{
  lib,
  ...
}:
{
  home = {
    username = "root";
    homeDirectory = "/root";
  };
  programs.starship.settings = lib.importTOML ./Modules/Features/starship/starship-root.toml;
}
