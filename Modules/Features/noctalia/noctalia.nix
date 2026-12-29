{
  inputs,
  ...
}:
{
  flake.homeModules.noctalia = { ... }:
  let
    configFile = builtins.fromTOML (builtins.readFile ./settings.toml);
  in
  {
    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      settings =
      # "configFile // {" or "lib.recursiveUpdate configFile {"
      configFile // {
        plugins = {
          enabled = [ "noctalia/rbw-enhanced" ];
          source = [
            {
              name = "community";
              kind = "path";
              location = "${inputs.noctalia-plugins}/rbw-enhanced";
              enabled = true;
            }
          ];
        };
        plugin_settings."noctalia/rbw-enhanced" = {  };
      };
    };
  };
}
