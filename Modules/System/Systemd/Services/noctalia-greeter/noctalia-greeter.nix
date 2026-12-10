{
  ...
}:
{
  flake.nixosModules.noctalia-greeter = { pkgs, ... }:
  {
    services = {
      displayManager.noctalia-greeter = {
        enable = true;
        settings = {
          monitor = "ASUSTek COMPUTER INC ROG PG258Q #ASP9OUVfHcfd"; 
          appearance = {
            wallpaper = "/home/ty/NixOS/Config/Theme/Wpapers/gruvbox-rainbow-nix.png";
            blur = true;
          };
        };
      };
      greetd = {
        enable = true;
        settings = {
          default-session = {
            command = "${pkgs.noctalia-greeter}/bin/noctalia-greeter";
            user = "greetd";
          };
        };
      }; 
    };
  };
}
