{
  ...
}:
{
  flake.nixosModules.uwsm = { ... }:
  {
    my.uwsmApps.apps = {
      herdr = {
        cmd = "ghostty -e herdr";
        slice = "c";
        desc = "Herdr";
      };
      ghostty = {
        cmd = "ghostty";
        slice = "c";
        desc = "Ghostty";
      };
      doom = {
        cmd = "doom-emacs";
        slice = "a";
        desc = "Doom Emacs";
      };
      emacs = {
        cmd = "emacs --init-directory=/home/ty/NixOS/Modules/Features/emacs/emacs.d --debug-init";
        slice = "a";
        desc = "Emacs";
      };
      zen = {
        cmd = "zen-beta";
        slice = "d";
        desc = "Zen";
      };
      lutris = {
        cmd = "lutris";
        slice = "g";
        desc = "Lutris";
      };
      steam = {
        cmd = "steam";
        slice = "g";
        desc = "Steam";
      };
      steamscope = {
        cmd = "gamescope --backend wayland -w 1280 -h 720 -W 1920 -H 1080 -r 234 -f -e --force-grab-cursor -- steam";
        slice = "g";
        desc = "Steam Gamescope";
      };
      gscope = {
        cmd = "gamescope --backend wayland -w 1280 -h 720 -W 1920 -H 1080 -r 234 -f -e --force-grab-cursor --";
        slice = "g";
        desc = "Gamescope";
      };
      vesktop = {
        cmd = "vesktop";
        slice = "d";
        desc = "Vesktop";
      };
      obs = {
        cmd = "obs";
        slice = "a";
        desc = "OBS";
      };
      easyeffects = {
        cmd = "easyeffects";
        slice = "a";
        desc = "EasyEffects";
      };
      bitwarden ={
        cmd = "bitwarden";
        slice = "d";
        desc = "Bitwarden";
      };
      warpd = {
        cmd = "warpd --normal";
        slice = "d";
        desc = "Warpd";
      };
      warpd-hint = {
        cmd = "warpd --hint";
        slice = "d";
        desc = "Warpd Hint";
      };
      warpd-quadrant = {
        cmd = "warpd --grid";
        slice = "d";
        desc = "Warpd Quadrant";
      };
    };
  };
}
