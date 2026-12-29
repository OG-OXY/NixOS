{
  inputs,
  ...
}:
{
  flake.nixosModules.systemPackages = { pkgs, ... }:
  {
    programs.appimage = {
      enable = true;
      binfmt = true;
    };
    environment.systemPackages = let
      Cuda = pkgs.cudaPackages_12_6;
      Kde = pkgs.kdePackages;
      Kdenlive = Kde.kdenlive;
      Gst = pkgs.gst_all_1;
      Gimp = pkgs.gimp-with-plugins;
      Heroic = pkgs.heroic.override {
        extraPkgs = pkgs: [
          pkgs.gamemode
          pkgs.gamescope
        ];
      };
      Bottles = pkgs.bottles.override {
        removeWarningPopup = true;
      };
      Hunspell = pkgs.hunspell.withDicts (dicts: [
        dicts.en_US-large
      ]);
      Gsr = pkgs.gpu-screen-recorder.overrideAttrs (oldAttrs: {
        buildInputs = [ pkgs.ffmpeg_6 ] ++ (builtins.filter (p: pkgs.lib.getName p != "ffmpeg") (oldAttrs.buildInputs or []));
      });
      rbw = inputs.rbw.packages.${pkgs.stdenv.hostPlatform.system}.default;
      # Rbw = pkgs.rustPlatform.buildRustPackage {
      #   pname = "rbw";
      #   version = "master";
      #   src = inputs.rbw;
      #   cargoLock.lockFile = "${inputs.rbw}/Cargo.lock";
      # };
    in
    [
      # ============================================================================
      # 1. CORE SYSTEM, DISPLAY & DESKTOP SUITE
      # ============================================================================
      pkgs.xwayland-satellite
      pkgs.polkit_gnome
      pkgs.pinentry-qt
      pkgs.libnotify
      pkgs.zenity
      pkgs.quickshell
      pkgs.gnutls
      pkgs.xinit
      pkgs.xhost    
      pkgs.sqlite
      pkgs.sqlitecpp
      pkgs.sqlite-modern-cpp
      pkgs.sqlite-utils
      pkgs.sqlite-rsync
      pkgs.sqlite-vec
      pkgs.sqlit-tui
      Kde.kwin
      Kde.qtdeclarative
      Kde.qtsvg
      Kde.qt5compat
      Kde.breeze
    
      # ============================================================================
      # 2. SYSTEM MANAGEMENT & NIX FLAKE TOOLING
      # ============================================================================
      pkgs.nh
      pkgs.nix-output-monitor
      pkgs.nvd
      pkgs.fh
      pkgs.sops
      pkgs.age
    
      # ============================================================================
      # 3. INTERACTIVE SHELL & TERMINAL UTIL'S & UI'S
      # ============================================================================
      pkgs.noctalia
      pkgs.ghostty
      pkgs.yazi
      pkgs.starship
      pkgs.atuin
      rbw
      pkgs.fastfetch
      pkgs.ttyd
      pkgs.waypipe
      pkgs.wayvnc
      pkgs.chafa
      pkgs.glow
      pkgs.tealdeer
      pkgs.gdu
      pkgs.dua
      pkgs.tree
      pkgs.lolcat
      pkgs.electron
      
      # ============================================================================
      # 4. GUI APPLICATIONS
      # ============================================================================
      pkgs.bitwarden-desktop
      pkgs.vesktop
      pkgs.pavucontrol
      pkgs.qalculate-gtk
      pkgs.localsend
      pkgs.ventoy
    
      # ============================================================================
      # 5. GAMING, PROTON & WINE ENVIRONMENT
      # ============================================================================
      Heroic
      Bottles
      pkgs.lutris
      pkgs.umu-launcher
      pkgs.wineWow64Packages.stagingFull
      pkgs.winetricks
      pkgs.steam-run
      pkgs.steam-tui
      pkgs.steamcmd
      pkgs.protontricks
      pkgs.protonplus
      pkgs.steamtinkerlaunch
      pkgs.gamma-launcher
    
      # ============================================================================
      # 6. MEDIA PLAYBACK, CAPTURE, RECORDING & EDITING
      # ============================================================================
      # GUI & CLI Players
      pkgs.mpv
      pkgs.imv
      pkgs.mpd
      pkgs.playerctl

      # Video
      Kdenlive
      pkgs.frei0r
      pkgs.ladspaPlugins
      pkgs.rnnoise-plugin

      # Audio
      pkgs.audacity
      pkgs.ardour
      pkgs.whisper-cpp

      # Graphics Design
      Gimp
      pkgs.blender
    
      # Screen & Capture Utilities
      pkgs.obs-cmd
      pkgs.grim
      pkgs.slurp
      pkgs.wl-screenrec
      Gsr

      # Format Processing, Metadata & Encoding Core
      pkgs.ffmpeg_6-full
      pkgs.imagemagick
      pkgs.poppler-utils
      pkgs.v4l-utils
      pkgs.exiftool
      pkgs.resvg
      pkgs.mediainfo
    
      # GStreamer Engine & Plugins
      Gst.gstreamer
      Gst.gst-plugins-base
      Gst.gst-plugins-good
      Gst.gst-plugins-bad
      Gst.gst-plugins-ugly
    
      # ============================================================================
      # 7. AUDIO, NETWORK & HARDWARE MONITORING
      # ============================================================================
      pkgs.pipewire.jack
      pkgs.easyeffects
      pkgs.helvum
      pkgs.pulseaudio-ctl
      pkgs.btop
      pkgs.dysk
      pkgs.udiskie
      pkgs.iw
      pkgs.wavemon
    
      # ============================================================================
      # C / C++ TOOLCHAIN & COMPILERS
      # ============================================================================
      pkgs.gcc                        # Standard GNU C/C++ compiler suite
      pkgs.clang                      # LLVM C/C++ compiler suite
      pkgs.gdb                        # GNU Debugger
      pkgs.lldb                       # LLVM Debugger
      pkgs.cmake                      # Modern C/C++ build system
      pkgs.ninja                      # Fast parallel build tool
      pkgs.gnumake                    # Traditional Makefile tool
      pkgs.pkg-config                 # Shared library discovery utility
      pkgs.bear                       # Generates compile_commands.json for LSP indexing

      # ============================================================================
      # C / C++ LSP, FORMATTERS, & DIAGNOSTICS
      # ============================================================================
      pkgs.llvmPackages.clang-tools   # Provides clangd (LSP), clang-format, & clang-tidy
      pkgs.cppcheck                   # Static analysis & linting for C/C++
      pkgs.valgrind                   # Memory leak detection & profiling

      # ============================================================================
      # 8. DEVELOPMENT TOOLCHAIN & ENVIRONMENT BOOTSTRAPPING
      # ============================================================================
      # pkgs.devenv
      pkgs.jujutsu
      pkgs.git
      pkgs.gh
      pkgs.watchman
      pkgs.just
      pkgs.bun
      pkgs.bacon
      pkgs.cargo-edit
      pkgs.cargo-expand
      pkgs.qmk
      pkgs.nodejs_22
      pkgs.python3
      pkgs.uv
      pkgs.python3Packages.ipython
      pkgs.ruby
      pkgs.rubocop
      pkgs.rubyPackages.ruby-progressbar
      pkgs.rubyPackages.ruby-terminfo
      pkgs.rubyPackages.ruby2ruby
      pkgs.rubyPackages.launchy
      pkgs.rubyPackages.addressable
      pkgs.rubyPackages.ruby2_keywords
    
      # ============================================================================
      # 9. CLI's, MANIPULATION & HELPER UTILITIES
      # ============================================================================
      pkgs.binutils
      pkgs.pciutils
      pkgs.usbutils
      pkgs.wev
      pkgs.lshw
      pkgs.fzf
      pkgs.ripgrep
      pkgs.gawk
      pkgs.bat
      pkgs.fd
      pkgs.ethtool
      pkgs.lm_sensors
      pkgs.udisks2
      pkgs.wl-clipboard
      pkgs.cliphist
      pkgs.wtype
      pkgs.pandoc
      pkgs.w3m
      pkgs.curl
      pkgs.wget
      pkgs.wget2
      pkgs.aria2
      pkgs._7zz-rar
      pkgs.repomix
      pkgs.geminicommit
      pkgs.monero-cli
      Hunspell
    
      # ============================================================================
      # DISABLED PACKAGES (ORGANIZED BY SUBCATEGORY)
      # ============================================================================
      # For Rofi, Fuzzel, Etc.
      # pkgs.rofi-rbw-wayland
      # Bitwarden Cli (replaced with upgraded rust fork with TUI builtin)
      # pkgs.rbw
      # For Manually Editing Subtitle .srt Files with Python Scripts
      # pkgs.python3Packages.srt
      # pkgs.sway
      # pkgs.delicious-sddm-theme
      # pkgs.nvimpager
      # pkgs.sqlite3-to-mysql
      # pkgs.secretspec
      # py3.huggingface-hub
    
      # --- Disabled: Hyprland Ecosystem ---
      # pkgs.hyprpolkitagent
      # pkgs.waybar
      # pkgs.mako
      # pkgs.wofi
      # pkgs.hyprshot
      # pkgs.hyprpicker
      # pkgs.hyprpaper
    ] ++
    [
      # ============================================================================
      # ACTIVE FLAKE INPUTS & HARDWARE ACCELERATION TOOLCHAINS
      # ============================================================================
      inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.devenv.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.nix-citizen.packages.${pkgs.stdenv.hostPlatform.system}.rsi-launcher
      Cuda.cuda_nvcc
      Cuda.cudatoolkit
      # --- Disabled Flake Inputs ---
      # inputs.nvf.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
