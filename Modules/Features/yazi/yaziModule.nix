{
  inputs,
  ...
}:
{
  flake.nixosModules.yaziModule = { pkgs, lib, config, ... }:
  let
    cfg = config.programs.yazi;

    # Standalone Fish function package (replicates what Home Manager does behind the scenes)
    yaziFishFunction = pkgs.runCommand "yazi-fish-function" {} ''
      mkdir -p $out/share/fish/vendor_functions.d
      cat << 'EOF' > $out/share/fish/vendor_functions.d/y.fish
      function y
          set -l tmp (mktemp -t "yazi-cwd.XXXXX")
          command yazi $argv --cwd-file="$tmp"
          if read cwd <"$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
              builtin cd -- "$cwd"
          end
          rm -f -- "$tmp"
      end
      EOF
    '';

    yaziNushellFunction = pkgs.runCommand "yazi-nushell-function" {} ''
      mkdir -p $out/share/nushell/vendor/autoload
      cat << 'EOF' > $out/share/nushell/vendor/autoload/y.nu
      def --env y [...args] {
        let tmp = (mktemp -t "yazi-cwd.XXXXXX")
        ^yazi ...$args --cwd-file $tmp
        let cwd = (open $tmp)
        if $cwd != "" and $cwd != $env.PWD {
          cd $cwd
        }
        rm -fp $tmp
      }
      EOF
    '';
    
    yaziToml = pkgs.writeText "yazi.toml" ''
      [mgr]
      show_hidden = true
      sort_by = "alphabetical"
      sort_sensitive = false
      sort_reverse = false
      linemode = "size"
      cwd = { fg = "#00d8b6", bold = true }
      hovered = { fg = "#161616", bg = "#2551fe", bold = true }
      preview_hovered = { underline = true }

      # Border styling
      border_symbol = "│"
      border_style  = { fg = "#45475a" }

      # Tab Bar
      tab_active   = { fg = "#161616", bg = "#00d8b6", bold = true }
      tab_inactive = { fg = "#e2e8f0", bg = "#23252e" }

      [opener]
      # EDIT = [
      #     { run = 'hx "%s"', block = true, desc = "Helix", for = "unix" }
      # ]
      # VIEW =[
      #     { run = 'glow -p "%s"', block = true, desc = "Glow", for = "unix" }
      # ]
      # IMV = [
      #     { run = 'imv "%s"', orphan = true, desc = "View Image", for = "unix" }
      # ]
      # MPV = [
      #     { run = 'mpv "%s"', orphan = true,  desc = "Play", for = "unix" }
      # ]

      # [open]
      # rules = [
      #     # { mime = "text/*", use =  [ "EDIT", "VIEW" ] },
      #     { mime = "image/*", use = "MPV" },
      #     { mime = "video/*", use = "MPV" }
      #     # { url = "*.md", use = [ "VIEW", "EDIT" ] },
      #     # { url = "*.org", use = [ "VIEW", "EDIT" ] }
      # ]

      [status]
      separator_open  = ""
      separator_close = ""
      separator_style = { fg = "#23252e", bg = "#23252e" }

      # Mode badges (Normal / Select / Unset)
      mode_normal = { fg = "#161616", bg = "#00c853", bold = true }
      mode_select = { fg = "#161616", bg = "#fadb14", bold = true }
      mode_unset  = { fg = "#161616", bg = "#f02e6b", bold = true }

      # Permissions styling
      permissions_t = { fg = "#2551fe" }
      permissions_r = { fg = "#fadb14" }
      permissions_w = { fg = "#f06449" }
      permissions_x = { fg = "#00c853" }
      permissions_s = { fg = "#45475a" }

      # Filetype rules (THIS IS WHAT CONTROLS FILE COLORS IN YAZI)
      [filetype]
      rules = [
        # Directories -> Electric Blue
        { url = "*/", fg = "#2551fe", bold = true },
        
        # Executables -> Emerald Green
        { url = "*", is = "exec", fg = "#00c853", bold = true },
        
        # Symbolic links -> Bright Cyan
        { url = "*", is = "link", fg = "#00d8b6" },
        { url = "*", is = "orphan", fg = "#f02e6b" },
        
        # Plain / Regular files fallback -> Pure Crisp White
        { url = "*", fg = "#ffffff" }
      ]

      [git]
      unknown_sign   = " "
      unstaged_sign  = "-S"
      staged_sign    = "S"
      deleted_sign   = "-D"
      clean_sign     = "✔"
      ignored_sign   = "I"
      untracked_sign = "-T"
      added_sign     = "+S"
      updated_sign   = "U"
      
      # Git file status colors
      unstaged = { fg = "#2551fe" }
      staged   = { fg = "#00c853" }
      deleted  = { fg = "#f06449", bold = true }
      added    = { fg = "#00c853" }
      untracked = { fg = "#fadb14" }

      [plugin]
      # prepend_previewers = [
      #     { mime = "text/markdown", run = "glow" },
      #     { url = "*.md", run = "glow" },
      #     { mime = "text/org", run = "glow" },
      #     { url = "*.org", run = "glow" }
      # ]

      [[plugin.prepend_fetchers]]
      url   = "*"
      run   = "git"
      group = "git"
    '';

    # Native Lua initialization file
    yaziInit = pkgs.writeText "init.lua" ''
      require("full-border"):setup()
      require("starship"):setup()
      require("git"):setup {
          order = 1500,
      }
    '';

    # Fixed keymap configuration (Corrected syntax: manager.prepend_keymap)
    yaziKeymap = pkgs.writeText "keymap.toml" ''
      [[mgr.prepend_keymap]]
      on   = [ "c", "h" ]
      run  = "plugin chmod"
      desc = "Chmod selected files"
      [[mgr.prepend_keymap]]
      on   = [ "g", "t" ]
      run  = "cd ~/.local/share/Trash/files"
      desc = "Go to Trash"
      [[mgr.prepend_keymap]]
      on   = [ "g", "l" ]
      run  = "cd ~/.local"
      desc = "Go to ~/.local"
      [[mgr.prepend_keymap]]
      on   = [ "g", "b" ]
      run  = "cd ~/.local/bin"
      desc = "Go to ~/.local/bin"
      [[mgr.prepend_keymap]]
      on   = [ "g", "s" ]
      run  = "cd ~/.local/share"
      desc = "Go to ~/.local/share"
      [[mgr.prepend_keymap]]
      on   = [ "g", "t" ]
      run  = "cd ~/.local/state"
      desc = "Go to ~/.local/state"
      [[mgr.prepend_keymap]]
      on   = [ "g", "r" ]
      run  = "cd /run/current-system/sw"
      desc = "Go to /run/current-system/sw"
    '';

    # Merged theme configuration with all signs defined
    yaziTheme = pkgs.writeText "theme.toml" ''
      [git]
      unknown_sign   = " "
      unstaged_sign  = "-S"
      staged_sign    = "S"
      deleted_sign   = "-D"
      clean_sign     = "✔"
      ignored_sign   = "I"
      untracked_sign = "-T"
      added_sign     = "+S"
      updated_sign   = "U"
      unstaged = { fg = "blue" }
      deleted  = { fg = "red", bold = true }
    '';
    
    yaPack = inputs.ya-packs;
    yaShip = inputs.ya-ship;
  in
  {
    options.programs.yazi = {
      enableFishIntegration = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Enable Fish shell integration wrapper for Yazi";
      };
      enableNushellIntegration = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Enable Nushell integration wrappper for Yazi";
      };
    };
    
    config = lib.mkIf config.programs.yazi.enable {
      
      environment = {
        systemPackages = [
          (if cfg.enableFishIntegration then yaziFishFunction else null)
          (if cfg.enableNushellIntegration then yaziNushellFunction else null)
        ];
        pathsToLink = [
          (if cfg.enableFishIntegration then "/share/fish" else null)
          (if cfg.enableNushellIntegration then "/share/nushell" else null)
        ];
        etc = {
          #
        };
      };
      
      # 2. Link the configuration file natively
      systemd.userLinks = [
        { path = ".config/yazi/plugins/full-border.yazi"; source = "${yaPack}/full-border.yazi"; }
        { path = ".config/yazi/plugins/git.yazi"; source = "${yaPack}/git.yazi"; }
        { path = ".config/yazi/plugins/chmod.yazi"; source = "${yaPack}/chmod.yazi"; }
        { path = ".config/yazi/plugins/smart-filter.yazi"; source = "${yaPack}/smart-filter.yazi"; }
        { path = ".config/yazi/plugins/mount.yazi"; source = "${yaPack}/mount.yazi"; }
        { path = ".config/yazi/plugins/starship.yazi"; source = "${yaShip}"; }
        { path = ".config/yazi/yazi.toml"; source = "${yaziToml}"; }
        { path = ".config/yazi/init.lua"; source = "${yaziInit}"; }
        { path = ".config/yazi/keymap.toml"; source = "${yaziKeymap}"; }
        { path = ".config/yazi/theme.toml"; source = "${yaziTheme}"; }
      ];
    };
  };
}
