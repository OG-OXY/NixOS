{
  ...
}:
{
  flake.nixosModules.services = { ... }:
  {
    services.kmscon = {
      enable = true;
      config = {
        hwaccel = true;
        colors = "#121212,#ff4433,#33cc55,#ffaa22,#2255ff,#cc33ff,#00e5ff,#e0e0e0,#555555,#ff6655,#55ff77,#ffcc44,#4477ff,#ff55ff,#55ffff,#ffffff";
      };
    };
  };
}
