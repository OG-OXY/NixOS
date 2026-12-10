{
  ...
}:
{
  flake.nixosModules.services = { ... }:
  {
    services.logind.settings = {
      Login = {
        IdleAction = "ignore";
        HandleBrightnessKeys = "ignore";
        HandlePowerKey = "ignore";
        HandleLidSwitch = "ignore";
        HandleLidSwitchExternalPower = "ignore";
      };
    };
  };
}
