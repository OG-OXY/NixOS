{
  ...
}:
{
  flake.nixosModules.services = { ... }:
  {
    services.logind.settings = {
      Login = {
        IdleAction = "ignore";
        HandlePowerKey = "ignore";
        HandleLidSwitch = "ignore";
        HandleLidSwitchExternalPower = "ignore";
      };
    };
  };
}
