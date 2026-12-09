{
  ...
}:
{
  flake.homeModules.home = { ... }:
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
      activation.removeLegacyNixArtifacts = ''
        rm -f $HOME/.nix-profile $HOME/.steampath
      '';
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
