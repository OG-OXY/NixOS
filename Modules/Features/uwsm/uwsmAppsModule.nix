{
  ...
}:
{
  flake.nixosModules.uwsmAppsModule = { config, lib, pkgs, ... }:
  let
    cfg = config.my.uwsmApps;

    sliceMap = {
      a = "a";
      b = "b";
      s = "s";
      c = "core.slice";
      g = "games.slice";
      d = "disposable.slice";
    };

    appType = lib.types.submodule {
      options = {
        cmd = lib.mkOption {
          type = with lib.types; either nonEmptyStr (listOf nonEmptyStr);
          description = "Executable string or argv list to launch.";
        };
        slice = lib.mkOption {
          type = lib.types.str;
          default = "a";
          description = "Slice selector or shorthand (a, b, s, c, games, disposable, core, or *.slice).";
        };
        unitType = lib.mkOption {
          type = lib.types.nullOr (lib.types.enum [ "scope" "service" ]);
          default = "scope";
        };
        unit = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
          default = null;
        };
        appName = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
          default = null;
        };
        desc = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
          default = null;
        };
        silence = lib.mkOption {
          type = lib.types.nullOr (lib.types.enum [ "out" "err" "both" ]);
          default = null;
        };
        terminal = lib.mkOption {
          type = lib.types.bool;
          default = false;
        };
        props = lib.mkOption {
          type = lib.types.listOf lib.types.str;
          default = [ ];
        };
        startup = lib.mkOption {
          type = lib.types.bool;
          default = false;
        };
      };
    };

    resolveSlice = s:
      if lib.hasAttr s sliceMap then sliceMap.${s} else s;

    mkUwsmArgs = name: app:
      let
        sliceVal = resolveSlice app.slice;
        descVal = if app.desc != null then app.desc else name;
        unitArgs =
          if app.unit != null then [ "-u" app.unit ]
          else [ ];
        unitTypeArgs = lib.optionals (app.unitType != null) [ "-t" app.unitType ];
        propArgs = lib.concatMap (p: [ "-p" p ]) app.props;
        termArgs = lib.optional app.terminal "-T";
        appNameVal = if app.appName != null then app.appName else name;
        silenceArgs = lib.optionals (app.silence != null) [ "-S" app.silence ];        cmdArgs =
        if builtins.isList app.cmd
          then app.cmd
          else lib.filter (s: s != "") (lib.splitString " " app.cmd);
      in
      [
        "app"
        "-s" sliceVal
      ] ++ unitTypeArgs ++ [
        "-a" appNameVal
        "-d" descVal
      ] ++ silenceArgs ++ unitArgs ++ propArgs ++ termArgs ++ [ "--" ] ++ cmdArgs;

    # Map app names -> shell-escaped uwsm command strings
    launchCommands = lib.mapAttrs (name: app:
      lib.escapeShellArgs ([ "uwsm" ] ++ (mkUwsmArgs name app))
    ) cfg.apps;

    # Generate a case-dispatch script: `uwsmapp <name> [extra-args...]`
    dispatchCases = lib.concatStringsSep "\n" (lib.mapAttrsToList (name: cmdStr: ''
      ${lib.escapeShellArg name})
        shift
        exec ${cmdStr} "$@"
        ;;
    '') launchCommands);

    uwsmApps = pkgs.writeShellScriptBin "uwsmapp" ''
      set -euo pipefail
      silence_args=()
      if [ "''${1:-}" = "-S" ]; then
        silence_args=(-S "''${2:?missing -S value}")
        shift 2
      fi
      if [ "$#" -eq 0 ]; then
        exec uwsm app "''${silence_args[@]}" --
      fi
      case "$1" in
      ${dispatchCases}
        app)
          shift
          exec uwsm app "$@"
          ;;
        *)
          exec uwsm app "''${silence_args[@]}" "$@"
          ;;
      esac
    '';
  in
  {
    options.my.uwsmApps = {
      apps = lib.mkOption {
        type = lib.types.attrsOf appType;
        default = { };
      };
    };

    config = {
      environment.systemPackages = [ uwsmApps ];
    };    
  };
}
