{
  ...
}:
{
  flake.homeModules.fish = { pkgs, ... }:
  let
    fnBody = path: builtins.readFile path;
    cfgDir = "/home/ty/.local/share/armaR/configs";
  in
  {
    programs.fish = {
      enable = true;
      functions = {
        fish_user_key_bindings = {
          description = "User defined keybindings";
          body = fnBody ./.fish/fish_user_key_bindings.fish;
        };
        jor = { 
          description = "Fuzzy select a past operation to RESTORE working copy state";
          body = ''
            jj status > /dev/null 2>&1
            jj op log --no-graph --template 'if(!description.starts_with("args: jj log"), id.short() ++ "\t" ++ user ++ "\t" ++ time.start().ago() ++ "\t" ++ description ++ "\n")' -n 100 | fzf --delimiter="\t" --with-nth=2.. --preview 'jj diff --git --at-op {1}' --preview-window=right:50% --bind 'enter:execute(read -p "echo -e \"\nRestore operation {1}? [y/N] \"" -l confirm; if test "$confirm" = "y" -o "$confirm" = "Y"; echo -e "\n[Restoring operation {1}...]"; jj op restore {1}; else; echo -e "\n[Aborted restoration for {1}]"; end)+accept'
          '';
        };
        jol = {
          description = "Browse jj operation log history with live diff preview";
          body = ''
            jj status > /dev/null 2>&1
            jj op log --no-graph --template 'if(!description.starts_with("args: jj log"), id.short() ++ "\t" ++ user ++ "\t" ++ time.start().ago() ++ "\t" ++ description ++ "\n")' -n 100 | fzf --delimiter="\t" --with-nth=2.. --preview 'jj diff --git --at-op {1}' --preview-window=right:50%
          '';
        };
        gemmy = {
          description = "Gemini-Flash API_KEY Rotation Script (unlimited gemmy flash!)";
          body = ''
            set -l keys "$GEMINI_KEY_1" "GEMINI_KEY_2" "GEMINI_KEY_3"
            set -l key_count (count $keys)
            if test $key_count -eq 0 -o "$keys[1]" = ""
                echo "Error: Gemini keys not found in session environment!"
            end
    
            set -l selected_key $keys[(math 1 + (random) % $key_count)]

            echo "=== Launching OpenCode with Gemini Flash, Rotating Keys! ==="
            env GEMINI_API_KEY=$selected_key opencode $argv
          '';
        };
        logout = {
          description = "Logout of Niri UWSM Session to Greeter";
          body = ''
            # Option 1: Quit Niri directly (recommended for UWSM)
            if type -q niri
                niri msg action quit; and uwsm stop -s
            else
                uwsm stop -s
            end
          '';
        };
        makeorg = {
          description = "Convert all files in PWD from Markdown to Org";
          body = fnBody ./.fish/makeorg.fish;
        };
        record = {
          description = "Dynamicaly Get Display Connector DP-* and Set Output In gpu-screen-recorder to $rog_connector";
          body = fnBody ./.fish/record.fish;
        };
        obs-switch-scene = {
          description = "Toggle Function for 'obs-cmd'";
          body = ''
            set -l out (obs-cmd scene current)
            set -l scene (string match -r 'Current scene:\s*(.+)$' $out | tail -n 1)
            if test "$scene" = "Monitor 1"
              obs-cmd scene switch "Monitor 2"
            else
              obs-cmd scene switch "Monitor 1"
            end
          '';
        };
        ars = {
          description = "Start Arma Reforger Server Service With a Configuration";
          body = ''
            set -l cfg (string replace -r '\.json$' "" -- "$argv[1]")
            if test -z "$cfg"
              set cfg LRML
            end

            set -l unit "arserver@$cfg.service"
            set -l flags $argv[2..-1]

            if systemctl is-active --quiet $unit
              echo "Stopping $unit..."
              doas systemctl stop $flags $unit
            else
              echo "Starting $unit..."
              doas systemctl start $flags $unit
            end
          '';
        };
      };

      shellAliases = {
      };

      shellAbbrs = {
        hl = "hx";
        su = "sudo -i";
        ls = "ls -a";
        yy = "doas yazi";
        bt = "doas btop";
        cds = "cd ~/NixOS";
        cdd = "cd ~/Documents";
        cdn = "cd ~/Documents/ORG";
        cdv = "cd ~/Documents/.vault";
        cdc = "cd ~/.config";
        cdl = "cd ~/.local";
        cdsh= "cd ~/.local/share";
        cdb = "cd ~/.local/bin";
        cdst = "cd ~/.local/state";
        cdsx = "cd ~/.local/share/steel";
        j = "jjui";
        jd = "jj d";
        jdp = "jj d -r @-";
        jl = "jj l";
        js = "jj s";
        jc = "jj commit -m \"";
        jre = "jj rebase -s master -d exp";
        jrm = "jj rebase -s exp -d master";
        jbs = "jj bookmark set master exp -r @";
        jmc = "jj new master exp";
        jnm = "jj new master";
        jne = "jj new exp";
        jbm = "jj bookmark set master -r @";
        jbe = "jj bookmark set exp -r @";
        jdc = "jj describe -m \"";
        jgp = "jj git push --all --allow-empty-description";
        jgpb = "jj git push --bookmark";
        nr = "nix run nixpkgs#";
        nrs = "nh os switch .";
        nrsu = "nh os switch . --update";
        nrt = "nh os test .";
        nrtu = "nh os test . --update";
        nvf = "nvfetch-update";
        nrvm = "nh os vm-build .";
        vm = "./result/bin/run-nixos-vm";
        nrb = "nh os build .";
        nc = "doas nh clean all";
        nck = "doas nh clean all --keep 5";
        nb = "nix-backup";
        nub = "nix-upgrade-backup";
        dfr = "df -h /"; # Storage Analysis on /;
        dfb = "df -h /boot"; # Storage Analysis on /boot;
        dfrv = "df -h | grep /"; # Verbose Storage Analysis on /;
        dfbv = "df -h | grep /boot"; # Verbose Storage Analysis on /boot;
        dfmv = "df -h | grep /mnt"; # Verbose Storage Analysis on /;
        pcig = "lspci | grep \'|\'";
        doom = "doom-emacs";
        ds = "systemctl --user restart doom";        
        es = "systemctl --user restart emacs";
        dt = "${pkgs.emacs-pgtk}/bin/emacsclient -s doom -t";
        et = "${pkgs.emacs-pgtk}/bin/emacsclient -s emacs -t";
        dc = "${pkgs.emacs-pgtk}/bin/emacsclient -s doom -c -a ''";
        ec = "${pkgs.emacs-pgtk}/bin/emacsclient -s emacs -c -a ''";
        ts = "doas tailscale up";
        btc = "doas bluetoothctl connect 21:35:F7:94:2E:26";
        keychron = "nix run nixpkgs#chromium";
        gamma-mo2 = "cd '/home/ty/Games/GAMMA'; and env WINEPREFIX='/home/ty/.local/share/Steam/steamapps/compatdata/2971831619/pfx' umu-run '/home/ty/Games/GAMMA/ModOrganizer.exe'";
        steamrun = "gamescope --backend wayland -w 1280 -h 720 -W 1920 -H 1080 -r 240 -f -e --force-grab-cursor -- steam";
      };

      shellInit = ''
        set -g fish_color_command ffaa22 # your preferred fiery orange/yellow
        set -g fish_color_param 2255ff  # your preferred deep blue
        
        # High-contrast custom palette for the rest
        set -g fish_color_normal ffaa22 #e0e0e0           # Clean bright foreground
        set -g fish_color_quote ff6655            # Fiery red-orange for strings
        set -g fish_color_redirection 00e5ff      # Bright Niri cyan for IO redirects
        set -g fish_color_end ff79c6              # Hot pink/magenta for end separators
        set -g fish_color_error ff4433            # Bright red for errors
        set -g fish_color_comment 555555          # Deep gray for comments
        set -g fish_color_match --background=2255ff # Deep blue background for matched text
        set -g fish_color_selection white --bold --background=555555
        set -g fish_color_search_match bryellow --background=555555
        set -g fish_color_operator cc33ff         # Magenta for operators
        set -g fish_color_escape ffcc44           # Bright orange-yellow for escapes
        set -g fish_color_autosuggestion 555555   # Subtle dark gray for autosuggestions
        set -g fish_color_cwd 55ff77              # Vibrant green for working directory
        set -g fish_color_cwd_root ff4433         # Warning red for root cwd
        set -g fish_color_user brgreen            # Bright green for user
        set -g fish_color_host normal             # Default for host
        set -g fish_color_status ff4433           # Red status indicator
        set -g fish_color_valid_path --underline  # Underlined valid paths
        
        # Pager menus
        set -g fish_pager_color_prefix white --bold
        set -g fish_pager_color_completion normal
        set -g fish_pager_color_description ffcc44 --dim
        set -g fish_pager_color_progress brwhite --background=00e5ff
      '';

      interactiveShellInit = ''
        set -g fish_handle_reflow 1
        set -U fish_ambiguous_width 1
        set -U fish_emoji_width 1
        set -gx STARSHIP_SHELL "fish"
        set -g fish_greeting "Welcome to NixOS!"

        function __devenv_auto_greeting --on-event fish_prompt
            if set -q SHOW_PROJECT_GREETING
                set -e SHOW_PROJECT_GREETING
                
                switch "$PWD"
                    case "*/Develop/C*"
                        echo "⚡ C/C++ Development Environment Active"
                        gcc --version | head -n 1
                        cmake --version | head -n 1
                    case "*/Develop/Rust*"
                        echo "🦀 Rust Development Environment Active"
                        rustc --version
                    case "*/Develop/Web*"
                        echo "🌐 Web Development Environment Active"
                        node --version
                    case "*/Develop/QMK*"
                        echo "  QMK Firmware Environment Active"
                        qmk --version
                    case '*'
                        echo "❄  Devenv Environment Active"
                end
            end
        end

        if test "$USER" = "root"
            ${pkgs.fastfetch}/bin/fastfetch 2>/dev/null
            set -gx ATUIN_CONFIG_DIR "/root/.config/atuin"
        else
            set -gx ATUIN_CONFIG_DIR "$HOME/.config/atuin"
            ${pkgs.fastfetch}/bin/fastfetch
        end

        if type -q devenv
            devenv hook fish | source
        end
      '';

      plugins =
      let
        fish = pkgs.fishPlugins;
        mkPlugin = pkg: {
          name = pkg.pname or pkg.name;
          src = pkg.src or pkg;
        };
      in
      (map mkPlugin [
        fish.bass
        fish.fzf-fish
        fish.autopair
        fish.sponge
        fish.done
      ])
      ++ [
        {
          name = "abbreviation-tips";
          src = pkgs.fetchFromGitHub {
            owner = "gazorby";
            repo = "fish-abbreviation-tips";
            rev = "v0.7.0";
            sha256 = "sha256-F1t81VliD+v6WEWqj1c1ehFBXzqLyumx5vV46s/FZRU=";
          };
        }
        {
          name = "fish-you-should-use";
          src = pkgs.fetchFromGitHub {
            owner = "paysonwallach";
            repo = "fish-you-should-use";
            rev = "master";
            sha256 = "sha256-MmGDFTgxEFgHdX95OjH3jKsVG1hdwo6bRht+Lvvqe5Y=";
          };
        }
      ];
    };
    xdg.configFile = {
      "fish/completions/arserver.fish".text = ''
        complete -c arserver -f -a '(basename -s .json "${cfgDir}"/*.json 2>/dev/null)'
        complete -c arserver -l no-update -d 'Skip steamcmd app_update'
        complete -c arserver -l dry-sync -d 'Preview mod sync without moving files'
      '';
      "fish/completions/arsync.fish".text = ''
        complete -c arsync -f -a '(basename -s .json "${cfgDir}"/*.json 2>/dev/null)'
        complete -c arsync -l dry-run -d 'Preview mod sync without moving files'
        complete -c arsync -s h -l help -d 'Show usage'
      '';
      "fish/completions/ars.fish".text = ''
        complete -c ars -f
        complete -c ars -n '__fish_is_first_arg' -a '(basename -s .json "${cfgDir}"/*.json 2>/dev/null)' -d 'Server config'
        complete -c ars -n 'not __fish_is_first_arg' -l no-block -d 'Do not wait for operation to finish'
        complete -c ars -n 'not __fish_is_first_arg' -l runtime -d 'Stop/start until next reboot'
      '';
    };
  };
  flake.nixosModules.fish = { pkgs, ... }:
  let
    # fishBin = name: path:
    #   pkgs.writers.writeFishBin name (builtins.readFile path);
    arsyncPy = pkgs.writers.writePython3Bin "arsync-sync" {
      flakeIgnore = [ "E501" ];
    } (builtins.readFile ./.py/arsync.py);

    arsyncFish = pkgs.writers.writeFishBin "arsync" (
      builtins.replaceStrings
        [ "exec arsync-sync" ]
        [ "exec ${arsyncPy}/bin/arsync-sync" ]
        (builtins.readFile ./.fish/arsync.fish)
    );

    arserverFish = pkgs.writers.writeFishBin "arserver" (
      builtins.readFile ./.fish/arserver.fish
    );
  in
  {
    programs.fish.enable = true;
    environment.systemPackages = [
      arsyncPy
      arsyncFish
      arserverFish
      # (fishBin "arsync" ./.fish/arsync.fish)
      # (fishBin "arserver" ./.fish/arserver.fish)
    ];
  };
}
