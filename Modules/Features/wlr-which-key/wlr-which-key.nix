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
            desc = "Run";
            cmd = "warpd  --normal";
          }
          {
            key = "h";
            desc = "Hint";
            cmd = "warpd --hint";
          }
          {
            key = "q";
            desc = "Quadrant";
            cmd = "warpd --grid";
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
            cmd = "ghostty -e herdr";
          }
          {
            key = "g";
            desc = "Ghostty";
            cmd = "ghostty";
          }
          {
            key = "z";
            desc = "Zen";
            cmd = "zen-beta";
          }
          {
            key = "d";
            desc = "Doom";
            cmd = "doom-emacs";
          }
          {
            key = "e";
            desc = "Emacs";
            cmd = "emacs --init-directory=/home/ty/NixOS/Modules/Features/emacs/emacs.d --debug-init";
          }
          {
            key = "s";
            desc = "Steam";
            cmd = "steam";
          }
          {
            key = "u";
            desc = "Lutris";
            cmd = "lutris";
          }
          {
            key = "v";
            desc = "Vesktop";
            cmd = "vesktop";
          }
          {
            key = "o";
            desc = "OBS";
            cmd = "obs";
          }
          {
            key = "x";
            desc = "EasyEffects";
            cmd = "easyeffects";
          }
          {
            key = "r";
            desc = "Rbw";
            cmd = "ghostty -e rbw tui";
          }
          {
            key = "b";
            desc = "Bitwarden";
            cmd = "bitwarden";
          }
        ];
      };
    };
  };
}
# {
# key = "d";
# desc = "Doom";
# cmd = "uwsm app -- emacsclient -s doom -c";
# }
# {
# key = "e";
# desc = "Emacs";
# cmd = "uwsm app -- emacsclient -s emacs -c";
# }
