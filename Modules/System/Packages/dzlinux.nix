{
  ...
}:
{
  flake.nixosModules.dzlinux = { pkgs, ... }:
  let
    dzlinux = pkgs.appimageTools.wrapType2 {
      pname = "dzlinux";
      version = "2.1.5";

      src = pkgs.fetchurl {
        url = "https://github.com/dawiisss/DzLinux/releases/download/v2.1.5/DzLinux-2.1.5.AppImage";
        hash = "sha256-zj//ickGzIVVeZOiCBGMFI/0MFAA7WGtFAaiP58V6XI=";       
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
