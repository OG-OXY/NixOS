
{
  ...
}:
{
  flake.nixosModules.dzlinux = { pkgs, lib, nvfetchSources, ... }:
  let
    srcInfo = nvfetchSources.dzlinux or null;

    dzlinux =
      if srcInfo == null then null else pkgs.appimageTools.wrapType2 {
        inherit (srcInfo) pname version src;

        extraPkgs = [
          pkgs.gtk3
          pkgs.glib
          pkgs.nss
          pkgs.nspr
          pkgs.dbus
          pkgs.atk
          pkgs.cups
          pkgs.libdrm
          pkgs.mesa
          pkgs.libxkbcommon
          pkgs.pango
          pkgs.cairo
          pkgs.alsa-lib
          pkgs.libX11
          pkgs.libXcomposite
          pkgs.libXdamage
          pkgs.libXext
          pkgs.libXfixes
          pkgs.libXrandr
          pkgs.libxcb
        ];

        meta = {
          description = "DayZ server browser and mod manager for Linux";
          homepage = "https://github.com/dawiisss/DzLinux";
          mainProgram = "dzlinux";
          platforms = pkgs.lib.platforms.linux;
        };
      };
  in
  {
    environment.systemPackages = lib.optional (dzlinux != null) dzlinux;
  };
}
