{
  aspects,
  inputs,
  lib,
  ...
}: let
  agents = {
    claude-code = {
      package = "claude-code";
      directories = [".claude"];
      files = [".claude.json"];
      context = lib.concatMapStringsSep "\n" builtins.readFile [./ai/AGENTS.md ./ai/nixos-rebuilds.md];
    };
    codex = {
      package = "codex";
      directories = [".codex"];
      context = ./ai/AGENTS.md;
    };
    opencode = {
      package = "opencode";
      directories = [".config/opencode"];
      context = ./ai/AGENTS.md;
    };
    pi = {
      package = "pi";
      directories = [".pi"];
    };
    agy = {
      package = "antigravity-cli";
      directories = [".gemini"];
      context.GEMINI = ./ai/AGENTS.md;
    };
  };
in {
  flake.modules.nixos =
    lib.mapAttrs (_: agent: {
      imports = [aspects.home-manager];

      home-manager.sharedModules = [
        (
          {pkgs, ...}: let
            package = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.${agent.package};
          in {
            home.packages = lib.optional (!agent ? context) package;

            programs = lib.optionalAttrs (agent ? context) {
              ${agent.package} = {
                enable = true;
                inherit package;
                inherit (agent) context;
              };
            };

            home.file = {
              "VOICE.md".source = ./ai/VOICE.md;
              "OPINIONS.md".source = ./ai/OPINIONS.md;
            };

            home.persistence."/persist" = {
              inherit (agent) directories;
              files = agent.files or [];
            };
          }
        )
      ];
    })
    agents;
}
