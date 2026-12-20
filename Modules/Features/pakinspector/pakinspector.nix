{
  ...
}:
{
  flake.nixosModules.pak-inspector = { pkgs, ... }:
  let
    pakInspectorExe = pkgs.fetchurl {
      url = "https://github.com/FlipperPlz/PakExplorer/releases/download/preview-2/PakExplorer.exe";
      sha256 = "sha256-gEsYObJV4Zmc7Gabi/2yJTaYutnl3g/JGCjSmsYVahA=";
    };

    pak-inspector = pkgs.writeShellScriptBin "pak-inspector" ''
      set -euo pipefail
      export WINEPREFIX="''${XDG_DATA_HOME:-$HOME/.local/share}/wine/pakinspector"
      mkdir -p "$WINEPREFIX"
      exec ${pkgs.wineWow64Packages.stagingFull}/bin/wine ${pakInspectorExe} "$@"
    '';
  in
  {
    environment.systemPackages = [ pak-inspector ];
  };
}
