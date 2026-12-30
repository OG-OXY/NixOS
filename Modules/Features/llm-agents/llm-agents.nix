{
  inputs,
  ...
}:
{
  flake.nixosModules.llm-agents = { pkgs, ... }:
  let
    llm = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
  in
  {
    environment.systemPackages = [
      llm.herdr
      llm.opencode
      llm.hermes-agent
      llm.claude-code
      llm.pi
      llm.crush
      llm.antigravity-cli
      llm.goose-cli
      llm.copilot-cli
    ];
  };
}
