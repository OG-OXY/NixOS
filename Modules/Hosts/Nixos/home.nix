{
  ...
}:
{
  flake.homeModules.home = { pkgs, lib, ... }:
  {
    home = {
      stateVersion = "26.11";
      sessionPath = [
        "$HOME/.local/bin"
      ];
      sessionVariables = {
        EDITOR = "hx";
        VISUAL = "hx";
      };
      activation = {
        garbageCollect = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
          rm -f $HOME/.nix-profile $HOME/.steampath
          ${pkgs.findutils}/bin/find "$HOME" \
            -path '/home/ty/NixOS/.helix' -prune -o \
            -name '.helix' -exec ${pkgs.coreutils}/bin/rm -rf {} +
        '';
      };
    };

    programs = {
      carapace = {
        enable = true;
        enableNushellIntegration = true;
        enableFishIntegration = true;
      };
      direnv = {
        enable = true;
        enableNushellIntegration = true;
        enableFishIntegration = true;
      };
      home-manager.enable = true;
    };
  };
}
