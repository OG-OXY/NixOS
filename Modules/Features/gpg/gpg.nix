{
  ...
}:
{
  flake.nixosModules.gpg = { pkgs, ... }:
  {
    programs.gnupg.agent = {
      enable = true;
      enableSSHSupport = false;
      enableExtraSocket = true;
      pinentryPackage = pkgs.pinentry-qt;
      settings = {
        grab = true;
        default-cache-ttl = 28800;
        max-cache-ttl = 86400;
        allow-loopback-pinentry = true;
      };
    };
  };
}
