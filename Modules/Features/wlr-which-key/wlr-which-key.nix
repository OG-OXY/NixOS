{
  ...
}:
{
  flake.nixosModules.wlr-which-key = {  ... }:
  {
    programs.wlr-which-key = {
      enable = true;
      settings = {
        anchor = "center";
        font = "JetBrainsMono NFM 20";
      };
      menus = {
        warp = [
          {
            key = "d";
            desc = "Run (Normal Mode)";
            cmd = "uwsm app -- warpd  --normal";
          }
          {
            key = "h";
            desc = "Hint Mode";
            cmd = "uwsm app -- warpd --hint";
          }
          {
            key = "q";
            desc = "Quadrant Mode";
            cmd = "uwsm app -- warpd --grid";
          }
        ];
        apps = [
          {
            key = "l";
            desc = "Launcher";
            cmd = "noctalia msg panel-toggle launcher";
          }
          {
            key = "h";
            desc = "Herdr";
            cmd = "uwsm app -- ghostty -e herdr";
          }
          {
            key = "g";
            desc = "Ghostty";
            cmd = "uwsm app -- ghostty";
          }
          {
            key = "z";
            desc = "Zen";
            cmd = "uwsm app -- zen-beta";
          }
          {
            key = "d";
            desc = "Doom";
            cmd = "uwsm app -- emacsclient -s doom -c";
          }
          {
            key = "e";
            desc = "Emacs";
            cmd = "uwsm app -- emacsclient -s emacs -c";
          }
          {
            key = "s";
            desc = "Steam";
            cmd = "uwsm app -- steam";
          }
          {
            key = "u";
            desc = "Lutris";
            cmd = "uwsm app -- lutris";
          }
          {
            key = "v";
            desc = "Vesktop";
            cmd = "uwsm app -- vesktop";
          }
          {
            key = "o";
            desc = "OBS";
            cmd = "uwsm app -- obs";
          }
          {
            key = "x";
            desc = "EasyEffects";
            cmd = "uwsm app -- easyeffects";
          }
          {
            key = "b";
            desc = "Bitwarden";
            cmd = "uwsm app -- bitwarden";
          }
        ];
      };
    };
  };
}
