{
  lib,
  ...
}:
{
  home = {
    username = "ty";
    homeDirectory = "/home/ty";
  };
  programs.starship.settings = lib.importTOML ./Modules/Features/starship/starship.toml;
}
