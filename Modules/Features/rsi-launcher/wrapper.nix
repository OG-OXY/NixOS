{ ... }:
{
  flake.nixosModules.rsiLauncherWrapper = { pkgs, ... }:
  let
    rsiLauncherWrapper = pkgs.writers.writeFishBin "rsi-launcher" { } ''
      set -l conn (${pkgs.niri}/bin/niri msg outputs | ${pkgs.gawk}/bin/awk '
        /^Output / {
          if ($0 ~ /ROG PG258Q/) {
            match($0, /\(([^)]+)\)/, m)
            print m[1]
            exit
          }
        }
      ')

      if test -n "$conn"
        ${pkgs.xrandr}/bin/xrandr --output $conn --primary
      end

      exec rsi-launcher $argv
    '';
  in
  {
    environment.systemPackages = [
      rsiLauncherWrapper
    ];
  };
}
