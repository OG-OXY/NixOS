{
  ...
}:
{   
  flake.nixosModules.herdr = { pkgs, lib, ... }:
  {
    environment.systemPackages = [
      (pkgs.runCommand "herdr-completions" {} ''
        mkdir -p $out/share/fish/vendor_completions.d
        ${lib.getExe pkgs.herdr} completions fish > $out/share/fish/vendor_completions.d/herdr.fish
      '')
    ];
   
    # Superior tmpfiles approach
    systemd.userLinks = [
      { path = ".config/herdr/config.toml"; source = ./config.toml; type = "C+"; }
    ];
  };
}
