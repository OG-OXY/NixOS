{
  ...
}:
{
  flake.nixosModules.nvfetcher = { pkgs, ... }:
  let
    configFile = ./config.toml;
    sourcesDir = "/home/ty/NixOS/Modules/Features/nvfetcher/_sources";
    sourcesFile = "${sourcesDir}/generated.nix";
    sources =
      if builtins.pathExists sourcesFile
      then pkgs.callPackage sourcesFile { }
      else { };

    nvfetch-update = pkgs.writeShellApplication {
      name = "nvfetch-update";
      runtimeInputs = [ pkgs.nvfetcher ];
      text = ''
        mkdir -p "${sourcesDir}"
        nvfetcher -c "${configFile}" -o "${sourcesDir}"
      '';
    };
  in
  {
    _module.args.nvfetchSources = sources;
    environment.systemPackages = [
      pkgs.nvfetcher
      nvfetch-update
    ];
  };
}
