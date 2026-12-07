{
  ...
}:
{
  flake.nixosModules.arma3-dayzSA-launcher = { pkgs, ... }:
  let
    argparseSrc = pkgs.fetchFromGitHub {
      owner = "p-ranav";
      repo = "argparse";
      rev = "v3.2";
      hash = "sha256-w4IU8Yr+zPFOo7xR4YMHlqNJcEov4KU/ppDYrgsGlxM=";
    };

    steamworksSrc = pkgs.fetchurl {
      url = "https://partner.steamgames.com/downloads/steamworks_sdk_165.zip";
      hash = "sha256-jEJ5LgkQCYjjHj3Aad4usbxgcCoERbs3KYugxUBnwgI=";
    };

    curlppRawSrc = pkgs.fetchFromGitHub {
      owner = "jpbarrette";
      repo = "curlpp";
      rev = "v0.8.1";
      hash = "sha256-M/PYA/CW6sc7JO67b7QulogIpguZGCz5JF01mK2lHqw=";
    };

    curlppSrc = pkgs.runCommand "curlpp-src-patched"
      {
        nativeBuildInputs = [ pkgs.python3 ];
      }
      ''
        cp -r ${curlppRawSrc} $out
        chmod -R u+w $out
        python3 - "$out/include/curlpp/Options.hpp" << 'EOF'
import sys
from pathlib import Path

p = Path(sys.argv[1])
text = p.read_text()
text = text.replace(
    "typedef curlpp::OptionTrait<curl_closepolicy, CURLOPT_CLOSEPOLICY> ClosePolicy;",
    "typedef curlpp::OptionTrait<int, static_cast<CURLoption>(0)> ClosePolicy;",
)
p.write_text(text)
EOF
      '';

    steamworksDir = pkgs.runCommand "steamworks-sdk-unpacked"
      {
        nativeBuildInputs = [ pkgs.unzip ];
      }
      ''
        mkdir -p $out/bin/steam
        unzip -q ${steamworksSrc} -d $out
        if [ ! -d $out/include ] && [ -d $out/sdk/public ]; then
          mkdir -p $out/include
          cp -r $out/sdk/public/* $out/include/
        fi
        so_path=$(find $out -name "libsteam_api.so" \
          -path "*linux64*" | head -n 1)
        if [ -z "$so_path" ]; then
          so_path=$(find $out -name "libsteam_api.so" \
            | head -n 1)
        fi
        if [ -n "$so_path" ]; then
          cp "$so_path" $out/bin/steam/libsteam_api.so
        else
          echo "libsteam_api.so not found in SDK" >&2
          exit 1
        fi
      '';

    mkLauncher = pkgs.callPackage (
      {
        stdenv,
        fetchFromGitHub,
        cmake,
        ninja,
        pkg-config,
        unzip,
        git,
        curl,
        qt5,
        fmt,
        spdlog,
        nlohmann_json,
        pugixml,
        argparse,
      }:
      {
        dayzLauncher ? false,
      }:
      stdenv.mkDerivation {
        pname = if dayzLauncher then "dayz-linux-launcher" else "arma3-unix-launcher";
        version = "0.1.0";

        src = fetchFromGitHub {
          owner = "muttleyxd";
          repo = "arma3-unix-launcher";
          rev = "master";
          fetchSubmodules = true;
          hash = "sha256-7TY/qrsszFzITEeA6PNqC0ymE0SwUym6r5jkGBlre0s=";
        };

        nativeBuildInputs = [
          cmake
          ninja
          pkg-config
          unzip
          git
          qt5.wrapQtAppsHook
        ];

        buildInputs = [
          qt5.qtsvg
          qt5.qtbase
          curl
          fmt
          spdlog
          nlohmann_json
          pugixml
          argparse
        ];

        env = {
          NIX_CFLAGS_COMPILE = "-Wno-deprecated-declarations -isystem ${curlppSrc}/include";
          NIX_CXXFLAGS_COMPILE = "-Wno-deprecated-declarations -isystem ${curlppSrc}/include";
        };

        postPatch = ''
          substituteInPlace cmake/external_dependencies.cmake \
            --replace-fail \
              "GIT_REPOSITORY https://github.com/p-ranav/argparse.git" \
              "SOURCE_DIR ${argparseSrc}" \
            --replace-fail \
              "GIT_REPOSITORY https://github.com/jpbarrette/curlpp.git" \
              "SOURCE_DIR ${curlppSrc}"

          substituteInPlace src/common/fmt_custom_formatters.hpp \
            --replace-fail \
              "FormatContext &context)" \
              "FormatContext &context) const"

          substituteInPlace src/common/update_checker.cpp \
            --replace-fail \
              "__LINE__, tag_name," \
              "__LINE__, tag_name.dump(),"

          sed -i '1i #include <string>' \
            src/steam-integration/steam_integration_impl.hpp \
            src/steam-integration/steam_integration_stub.hpp \
            src/steam-integration/steam_integration_stub.cpp

          substituteInPlace src/dayz-linux-launcher/mainwindow.cpp \
            --replace-fail \
              "it->at(\"path\"), e.what()" \
              "it->at(\"path\").dump(), e.what()"

          substituteInPlace src/arma3-unix-launcher/mainwindow.cpp \
            --replace-fail \
              "it->at(\"path\"), e.what()" \
              "it->at(\"path\").dump(), e.what()"

          substituteInPlace src/dayz-linux-launcher/main.cpp \
            --replace-fail \
              "<argparse.hpp>" \
              "<argparse/argparse.hpp>"

          substituteInPlace src/arma3-unix-launcher/main.cpp \
            --replace-fail \
              "<argparse.hpp>" \
              "<argparse/argparse.hpp>"
        '';

        cmakeFlags =
          pkgs.lib.optional dayzLauncher "-DBUILD_DAYZ_LAUNCHER=ON"
          ++ [
            "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
            "-DFETCHCONTENT_SOURCE_DIR_ARGPARSE=${argparseSrc}"
            "-DFETCHCONTENT_SOURCE_DIR_STEAMWORKSSDK=${steamworksDir}"
            "-DFETCHCONTENT_SOURCE_DIR_CURLPP=${curlppSrc}"
          ];

        meta = {
          description =
            if dayzLauncher
            then "DayZ Standalone Unix launcher"
            else "Arma 3 Unix launcher";
          homepage = "https://github.com/muttleyxd/arma3-unix-launcher";
          mainProgram =
            if dayzLauncher
            then "dayz-linux-launcher"
            else "arma3-unix-launcher";
          platforms = pkgs.lib.platforms.linux;
        };
      }
    ) { };

    arma3Launcher = mkLauncher { dayzLauncher = false; };
    dayzLauncherPkg = mkLauncher { dayzLauncher = true; };
  in
  {
    environment.systemPackages = [
      arma3Launcher
      dayzLauncherPkg
    ];
  };
}
