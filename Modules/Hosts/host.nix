{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations."nixos" = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = { inherit inputs self; };
    modules = [
      {
        nixpkgs = {
          hostPlatform = "x86_64-linux";
          config = {
            allowUnfree = true;
            cudaSupport = true;
            cudaCapabilities = [ "6.1" ];
            allowUnsupportedSystem = true;
            permittedInsecurePackages = [
              "electron-39.8.10"
              "ventoy-1.1.18"
            ];
            problems.handlers = {
              "gtk+".broken = "ignore";
              nu_plugin_highlight.broken = "warn"; # or "ignore"
              comfyui.broken = "warn";
            };
          };
          overlays = [
            (_final: prev: 
            let
              stable = import inputs.nixpkgs-stable {
                system = prev.stdenv.hostPlatform.system;
                # inherit (prev) system;
                config = prev.config;
              };
              # patched = import inputs.nixpkgs-patched {
              #   system = prev.stdenv.hostPlatform.system;
              #   # inherit (prev) system;
              #   config = prev.config;
              # };
            in {
                 hello = stable.hello;
                 cudaPackages = prev.cudaPackages_12_9;
                 # devenv = patched.devenv;
                })
            inputs.rust-overlay.overlays.default
            inputs.emacs-overlay.overlays.default
            inputs.doom.overlays.default
          ];
        };
        hardware.enableRedistributableFirmware = true;
      }
      inputs.chaotic.nixosModules.default
      inputs.home-manager.nixosModules.home-manager
      inputs.sops.nixosModules.sops
      inputs.rusty-clip.nixosModules.default
      inputs.nix-index-database.nixosModules.default
      inputs.comfyui.nixosModules.default
      {
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          backupFileExtension = ".bak";
          sharedModules = [
            inputs.doom.homeModule
          ] ++ builtins.attrValues self.homeModules;
          users = {
            root = import ../../root.nix;
            ty = import ../../ty.nix;
          };
          extraSpecialArgs = {inherit inputs self;};
        };
      }
    ] ++ (builtins.attrValues self.nixosModules);
  };
}
# inputs.stylix.nixosModules.stylix
# inputs.nirinit.nixosModules.nirinit
