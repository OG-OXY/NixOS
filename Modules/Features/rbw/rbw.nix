{
  inputs,
  ...
}:
{
  flake.homeModules.rbw = { pkgs, ... }:
  {
    programs.rbw = {
      enable = true;
      package = inputs.rbw.packages.${pkgs.stdenv.hostPlatform.system}.default;
      settings = {
        email = "ogoxy.yt@gmail.com";
        pinentry = pkgs.pinentry-qt;
        lock_timeout = 86400;
        sync_interval = 1800;
      };
    };
  };
}
