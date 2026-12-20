{
  inputs,
  ...
}:
{
  flake.nixosModules.enfusion-tools = { pkgs, ... }:
  let
    enfusion-pak = pkgs.rustPlatform.buildRustPackage {
      pname = "enfusion-pak";
      version = "unstable";
      src = inputs.enfusion-tools;

      cargoLock = {
        lockFile = "${inputs.enfusion-tools}/Cargo.lock";
        outputHashes = {
          "vfs-0.13.0" = "sha256-EYI1uDzkCsdvDheQdjCQ1PYHKwmGP3e1UJ+t2hUDNBo=";
        };
      };

      cargoBuildFlags = [ "-p" "enfusion_pak" ];
      buildFeatures = [ "bin" ];
      doCheck = false;
    };
  in
  {
    environment.systemPackages = [ enfusion-pak ];
  };
}
