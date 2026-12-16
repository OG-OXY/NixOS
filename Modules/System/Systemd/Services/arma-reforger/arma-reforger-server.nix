{
  ...
}:
{
  flake.nixosModules.arma-reforger-server = { pkgs, ... }:
  let
    srvDir = "/home/ty/HDD/Games/armaR/server";
    cfgDir = "/home/ty/.local/share/armaR/configs";
    armaRDir = "/home/ty/.local/share/armaR";
    addonsDir = "${armaRDir}/addons";
    tmpDir = "/home/ty/HDD/Games/armaR/tmp";
    archiveDir = "/home/ty/HDD/Games/armaR/archive";

    arserverPre = pkgs.writeShellScript "arserver-pre" ''
      set -euo pipefail
      instance="''${1:-}"
      if [ -z "$instance" ]; then
        echo "arserver: missing instance name" >&2
        exit 1
      fi
      cfg="${cfgDir}/''${instance}.json"
      if [ ! -f "$cfg" ]; then
        echo "arserver: config not found: $cfg" >&2
        exit 1
      fi
      mkdir -p "${srvDir}" "${armaRDir}" "${addonsDir}" "${tmpDir}" "${archiveDir}"
      /run/current-system/sw/bin/arsync-sync "$cfg" "${addonsDir}" "${archiveDir}" 0
    '';

    armaServerShim = pkgs.writeShellScriptBin "ArmaReforgerServer" ''
      set -euo pipefail
      bin="${srvDir}/ArmaReforgerServer"
      if [ ! -x "$bin" ]; then
        echo "ArmaReforgerServer: missing executable at $bin" >&2
        exit 1
      fi
      cd "${srvDir}"
      exec /run/current-system/sw/bin/steam-run "$bin" "$@"
    '';
  in
  {
    environment.systemPackages = [
      armaServerShim
    ];

    systemd.services."arserver@" = {
      description = "Arma Reforger Dedicated Server (%i)";
      after = [ "network-online.target" ];
      wants = [ "network-online.target" ];
      serviceConfig = {
        Type = "simple";
        User = "ty";
        Group = "users";
        WorkingDirectory = srvDir;
        ExecStartPre = "${arserverPre} %i";
        ExecStart = "/run/current-system/sw/bin/steam-run ${srvDir}/ArmaReforgerServer -config ${cfgDir}/%i.json -profile ${armaRDir} -addonDownloadDir ${armaRDir} -addonsDir ${addonsDir} -addonTempDir ${tmpDir} -maxFPS 60 -nothrow";
        Restart = "on-failure";
        RestartSec = "10s";
      };
    };
  };
  flake.homeModules.arma-reforger-server = { config, ... }:
  {
    home.file = {
      ".local/share/Steam/steamapps/compatdata/1874880/pfx/drive_c/users/steamuser/Documents/My Games/ArmaReforger/addons".source =
        config.lib.file.mkOutOfStoreSymlink "/home/ty/.local/share/armaR/addons";
      # ".local/share/Steam/steamapps/compatdata/1874910/pfx/drive_c/users/steamuser/Documents/My Games/ArmaReforgerWorkbench/addons".source =
      #   config.lib.file.mkOutOfStoreSymlink "/home/ty/.local/share/armaR/addons";
    };
  };
}
