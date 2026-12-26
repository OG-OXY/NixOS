{
  ...
}:
{
  flake.nixosModules.security = { ... }:
  {
    security = {
      polkit.enable = true;
      rtkit.enable = true;
      sudo = {
        enable = true;
        extraRules = [
          {
            groups = [ "wheel" ];
            commands = [
              {
                command = "ALL";
                options = [ "NOPASSWD" ];
              }
            ];
          }
        ];
      };
      pam = {
        services.login = {
          enableKwallet = false;
          enableGnomeKeyring = true;
        };
        loginLimits = [
          {
            domain = "*";
            type = "-";
            item = "memlock";
            value = "unlimited";            
          }
        ];
      };
    };
  };
}
