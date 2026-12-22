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
            cmd = "uwsmapp warpd  --normal";
          }
          {
            key = "h";
            desc = "Hint";
            cmd = "uwsmapp warpd --hint";
          }
          {
            key = "q";
            desc = "Quadrant";
            cmd = "uwsmapp warpd --grid";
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
            cmd = "uwsmapp herdr";
          }
          {
            key = "g";
            desc = "Ghostty";
            cmd = "uwsmapp ghostty";
          }
          {
            key = "z";
            desc = "Zen";
            cmd = "uwsmapp zen";
          }
          {
            key = "d";
            desc = "Doom";
            cmd = "uwsmapp doom";
          }
          {
            key = "e";
            desc = "Emacs";
            cmd = "uwsmapp emacs";
          }
          {
            key = "s";
            desc = "Steam";
            cmd = "uwsmapp steam";
          }
          {
            key = "u";
            desc = "Lutris";
            cmd = "uwsmapp lutris";
          }
          {
            key = "v";
            desc = "Vesktop";
            cmd = "uwsmapp vesktop";
          }
          {
            key = "o";
            desc = "OBS";
            cmd = "uwsmapp obs";
          }
          {
            key = "x";
            desc = "EasyEffects";
            cmd = "uwsmapp easyeffects";
          }
          {
            key = "b";
            desc = "Bitwarden";
            cmd = "uwsmapp bitwarden";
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
