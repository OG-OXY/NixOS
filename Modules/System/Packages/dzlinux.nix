{
  ...
}:
{
  flake.nixosModules.dzlinux = { pkgs, ... }:
  let
    dzlinux = pkgs.appimageTools.wrapType2 {
      pname = "dzlinux";
      version = "2.1.3";

      src = pkgs.fetchurl {
        url = "https://github.com/dawiisss/DzLinux/releases/download/v2.1.3/DzLinux-2.1.3.AppImage";
        hash = "sha256-TMrKTLwXb9e7DwihYxGKMO7HHtRxk8iotcDgxdCdJgM=";       
      };

      extraPkgs = p: with p; [
        gtk3
        glib
        nss
        nspr
        dbus
        atk
        cups
        libdrm
        mesa
        libxkbcommon
        pango
        cairo
        alsa-lib
        libX11
        libXcomposite
        libXdamage
        libXext
        libXfixes
        libXrandr
        libxcb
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
    environment.systemPackages = [ dzlinux ];
  };
}
