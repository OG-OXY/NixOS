{
  ...
}:
{
  flake.nixosModules.mimeApps = { ... }:
  {
    xdg.mime = {
      enable = true;
      defaultApplications = {
        "image/jpeg" = [ "mpv.desktop" ];
        "image/png" = [ "mpv.desktop" ];
        "image/webp" = [ "mpv.desktop" ];
        "image/jxl" = [ "mpv.desktop" ];
        "image/bmp" = [ "mpv.desktop" ];
        "image/gif" = [ "mpv.desktop" ];
        "image/tiff" = [ "mpv.desktop" ];
        "image/svg+xml" = [ "mpv.desktop" ];
        "image/avif" = [ "mpv.desktop" ];
        "image/jpg" = [ "mpv.desktop" ];
        "image/web" = [ "mpv.desktop" ];
        "text/markdown" = [ "glow -p" ];
        "text/org" = [ "glow -p" ];
      };
    };
  };
}
