{
  ...
}:
{ 
  flake.nixosModules.helix = { pkgs, ... }:
  let
    Rust = pkgs.rust-bin.stable.latest.default.override {
      extensions = [ "rust-src" "rust-analyzer" "clippy" "rustfmt" ];
    };
  in
  {
    environment = {
      systemPackages = [
        pkgs.steelix
        pkgs.steel
        pkgs.steel-language-server
        # Proxy-LS
        pkgs.efm-langserver
        # NIX
        pkgs.nixd
        pkgs.deadnix
        pkgs.statix
        pkgs.nixfmt-rs
        # RUST
        Rust
        #PYTHON
        pkgs.basedpyright
        pkgs.ruff
        #RUBY
        pkgs.ruby-lsp
        pkgs.rufo
        pkgs.rubyfmt
        # Lisp
        pkgs.sbcl
        pkgs.roswell
        # SHELL
        pkgs.nu-lint
        pkgs.nufmt
        pkgs.fish-lsp
        pkgs.bash-language-server
        # JSON
        pkgs.vscode-json-languageserver
        pkgs.jq
        # YAML
        pkgs.yaml-language-server
        pkgs.yamllint
        pkgs.prettier
        # TOML
        pkgs.taplo
        # LUA
        pkgs.lua-language-server
        pkgs.hyprls
        pkgs.stylua
        # HTML
        pkgs.vscode-html-languageserver
        # Markdown
        pkgs.marksman
        pkgs.markdown-oxide
        pkgs.markdownlint-cli2
        pkgs.zk
        # CSS
        pkgs.vscode-css-languageserver
        # SQL
        pkgs.sqls
        pkgs.sqlint
        pkgs.sql-formatter
        pkgs.sqlfluff
        # JQ
        pkgs.jq-lsp
        pkgs.jqfmt
      ];
    };
  };
  flake.homeModules.helix = { config, ... }:
  {
    xdg.configFile = {
      "helix/config.toml".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/helix/config.toml";
      "helix/languages.toml".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/helix/languages.toml";
      "helix/themes/base16_custom.toml".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/helix/theme.toml";
      "helix/init.scm".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/helix/init.scm";
      "helix/helix.scm".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/helix/helix.scm";
      "efm-langserver/config.yaml".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/helix/efm-langserver.yaml";
    };
    home.file = {
      ".local/share/steel/cogs".source = config.lib.file.mkOutOfStoreSymlink "/home/ty/NixOS/Modules/Features/helix/cogs";
    };
  };
}
