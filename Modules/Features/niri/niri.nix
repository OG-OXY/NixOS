{
  ...
}:
{
  flake.nixosModules.niri = { pkgs, ... }:
  {
    programs = {
      niri.enable = true;
      uwsm = {
        enable = true;
        waylandCompositors = {
          niri = {
            prettyName = "Niri";
            comment = "Niri Scrollable Tiling Compositor Managed by UWSM.";
            binPath = "${pkgs.niri}/bin/niri";
          };
        };
      };
    };
  };
  flake.homeModules.niri = { config, ... }:
  {
    xdg.configFile = {
      "niri/config.kdl".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/niri/config.kdl";      
    };
  };
}
