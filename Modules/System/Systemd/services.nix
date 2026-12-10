{
  ...
}:
{
  flake.nixosModules.services = { ... }:
  {
    services = {
      dbus.enable = true;
      gnome.gnome-keyring.enable = true;
      power-profiles-daemon.enable = true;
      tailscale.enable = true;
      resolved.enable = false;
      pulseaudio.enable = false;
      libinput.enable = false;
      printing.enable = false;
    };
  };
}
