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
        deprecatedNix = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
          # ${pkgs.coreutils}/bin/chmod -R u+w $HOME/.nix-defexpr 2>/dev/null || true
          # ${pkgs.coreutils}/bin/chmod -R u+w $HOME/.nix-profile 2>/dev/null || true
          rm -rf $HOME/.local/state/nix $HOME/.nix-profile $HOME/.nix-defexpr $HOME/.steampath
        '';
        # garbageCollect = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        #   ${pkgs.findutils}/bin/find "$HOME" \
        #     -path '/home/ty/NixOS/.helix' -prune -o \
        #     -name '.helix' -exec ${pkgs.bash}/bin/sh -c '
        #       for p do
        #         ${pkgs.coreutils}/bin/chmod -R u+w "$p" 2>/dev/null || true
        #         ${pkgs.coreutils}/bin/rm -rf "$p" 2>/dev/null || true
        #       done
        #     ' _ {} +
        # '';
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
