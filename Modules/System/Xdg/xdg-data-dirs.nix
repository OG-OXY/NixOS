{
 ...
}:
{
  flake.nixosModules.xdg-data-dirs = { ... }:
  let
    hddPath = "/home/ty/HDD";
  in
  {
    environment.sessionVariables = {
      XDG_CACHE_HOME = "$HOME/.cache";
      XDG_CONFIG_HOME = "$HOME/.config";
      XDG_DATA_HOME = "$HOME/.local/share";
      XDG_STATE_HOME = "$HOME/.local/state";
      XDG_DESKTOP_DIR = "$HOME/.local/share/applications";
      XDG_PROJECTS_DIR = "$HOME/Develop";
      XDG_DOWNLOAD_DIR = "${hddPath}/Downloads";
      XDG_DOCUMENTS_DIR = "${hddPath}/Documents";
      XDG_PICTURES_DIR = "${hddPath}/Pictures";
      XDG_VIDEOS_DIR = "${hddPath}/Videos";
      XDG_MUSIC_DIR = "${hddPath}/Music";
      XDG_PUBLICSHARE_DIR = "${hddPath}/Public";
      XDG_TEMPLATES_DIR = "$HOME/.local/share/Templates";
    };
  };
  flake.homeModules.xdg-data-dirs = { config, ... }:
  let
    home = "${config.home.homeDirectory}";
    hddPath = "/home/ty/HDD";
    dirs = [ "Downloads" "Documents" "Pictures" "Videos" ];
  in
  {
    xdg = {
      cacheHome = "${config.home.homeDirectory}/.cache";
      stateHome = "${config.home.homeDirectory}/.local/state";
      dataHome = "${config.home.homeDirectory}/.local/share";
      userDirs = {
        enable = true;
        createDirectories = false;
        desktop = "${home}/.local/share/applications";
        projects = "${home}/Develop";
        download = "${hddPath}/Downloads";
        documents = "${hddPath}/Documents";
        pictures = "${hddPath}/Pictures";
        videos = "${hddPath}/Videos";
        music = "${hddPath}/Music";
        publicShare = "${hddPath}/Public";
        templates = "${home}/.local/share/Templates";
      };
    };
    home.file = builtins.listToAttrs (map (d: {
      name = d;
      value = {
        source = config.lib.file.mkOutOfStoreSymlink "${hddPath}/${d}";
      };
    }) dirs);
   };
}
