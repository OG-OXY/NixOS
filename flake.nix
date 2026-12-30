#flake.nix
{
  description = "System Flake";
  
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    # nixpkgs-patched.url = "github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6";
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:denful/import-tree";
    chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
    devenv.url = "github:cachix/devenv";
    rust-overlay.url = "github:oxalica/rust-overlay";
    emacs-overlay.url = "github:nix-community/emacs-overlay";
    rusty-clip.url = "github:OG-OXY/rusty-clip";
    rbw.url = "github:rylos/rbw";
    comfyui.url = "github:utensils/comfyui-nix";
    nix-gaming.url = "github:fufexan/nix-gaming";
    nix-citizen.url = "github:LovingMelody/nix-citizen";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops = {
      url = "github:mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    llm-agents = {
      url = "github:numtide/llm-agents.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    doom = {
      url = "github:marienz/nix-doom-emacs-unstraightened";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia-plugins = {
      url = "github:noctalia-dev/community-plugins";
      flake = false;
    };
    ya-packs = {
      url = "github:yazi-rs/plugins";
      flake = false;
    };
    ya-ship = {
      url = "github:Rolv-Apneseth/starship.yazi";
      flake = false;
    };
    enfusion-tools = {
      url = "github:landaire/enfusion_tools";
      flake = false;
    };
    nu_scripts = {
      url = "github:nushell/nu_scripts";
      flake = false;
    };
    cursors = {
      url = "github:OG-OXY/Cursors";
      flake = false;
    };
    base16-schemes = {
      url = "github:tinted-theming/schemes";
      flake = false;
    };
    ## Doom & Emacs Epkgs
    majutsu = {
      url = "github:0WD0/majutsu";
      flake = false;
    };
    image-roll = {
      url = "github:dalanicolai/image-roll.el";
      flake = false;
    };
    evil-stripped = {
      url = "github:OG-OXY/evil-stripped";
      flake = false;
    };
    helix-mode = {
      url = "github:mgmarlow/helix-mode";
      flake = false;
    };
  };
  
  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./Modules);
}
