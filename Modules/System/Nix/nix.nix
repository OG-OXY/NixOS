{
  ...
}:
{
  flake.nixosModules.nix = { ... }:
  {
    nix = {
      settings = {
        auto-optimise-store = true;
        download-buffer-size = 536870912;
        max-substitution-jobs = 128;
        use-xdg-base-directories = true;
        trusted-users = [ "root" "ty" "@wheel" ];
        experimental-features = [ "nix-command" "flakes" ];
        substituters = [
          "https://cache.nixos.org"
          "https://cache.nixos-cuda.org"
          "https://nix-community.cachix.org"
          "https://nix-citizen.cachix.org"
        ];
        trusted-public-keys = [
          "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
          "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
          "nix-citizen.cachix.org-1:lPMkWc2X8XD4/7YPEEwXKKBg+SVbYTVrAaLA2wQTKCo="
        ];
      };
      # Garbage collection.
      gc = {
        automatic = true;
        dates = "daily";
        options = "--delete-older-than 3d";
      };
      channel.enable = false;
    };
  };
}
