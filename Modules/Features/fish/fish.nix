{
  ...
}:
{
  flake.homeModules.fish = { pkgs, config, ... }:
  let
    # fnBody = path: builtins.readFile path;
  in
  {
    programs.fish = {
      enable = true;
      functions = {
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
              sudo systemctl stop $flags $unit
            else
              echo "Starting $unit..."
              sudo systemctl start $flags $unit
            end
          '';
        };
      };

      shellAbbrs = {
        hl = "hx";
        su = "sudo -i";
        ls = "ls -a";
        yy = "sudo yazi";
        bt = "sudo btop";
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
        nc = "sudo nh clean all";
        nck = "sudo nh clean all --keep 5";
        nb = "nix-backup";
        nub = "nix-upgrade-backup";
        dua = "dua i";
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
        ts = "sudo tailscale up";
        btc = "sudo bluetoothctl connect 21:35:F7:94:2E:26";
        keychron = "nix run nixpkgs#chromium";
        gamma-mo2 = "cd '/home/ty/Games/GAMMA'; and env WINEPREFIX='/home/ty/.local/share/Steam/steamapps/compatdata/2971831619/pfx' umu-run '/home/ty/Games/GAMMA/ModOrganizer.exe'";
        steamrun = "gamescope --backend wayland -w 1280 -h 720 -W 1920 -H 1080 -r 240 -f -e --force-grab-cursor -- steam";
      };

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
            rev = "master";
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

    # Test just setting the source to the parent Dir of the file so it symlinks everything in one line.
    xdg.configFile = {
      "fish/completions/arserver.fish".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/fish/completions/arserver.fish";
      "fish/completions/arsync.fish".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/fish/completions/arsync.fish";
      "fish/completions/ars.fish".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/fish/completions/ars.fish";
      "fish/conf.d/99_fish_init.fish".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/fish/conf.d/99_fish_init.fish";
      "fish/functions/fish_user_key_bindings.fish".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/fish/functions/fish_user_key_bindings.fish";
      "fish/functions/jol.fish".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/fish/functions/jol.fish";
      "fish/functions/jor.fish".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/fish/functions/jor.fish";
      "fish/functions/jj_diff.fish".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/fish/functions/jj_diff.fish";
      "fish/functions/cpcmdln.fish".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/fish/functions/cpcmdln.fish";
      "fish/functions/makeorg.fish".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/fish/functions/makeorg.fish";
      "fish/functions/record.fish".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/fish/functions/record.fish";
    };
  };
  flake.nixosModules.fish = { pkgs, ... }:
  let
    fishBin = name: path:
      pkgs.writers.writeFishBin name (builtins.readFile path);
  in
  {
    programs.fish.enable = true;
    environment.systemPackages = [
      (fishBin "arsync" ../../System/Bin/fish/arsync.fish)
      (fishBin "arserver" ../../System/Bin/fish/arserver.fish)
    ];
  };
}
