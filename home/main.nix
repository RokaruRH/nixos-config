{
  config,
  lib,
  username,
  ...
}:
let
  home_dots = "${config.home.homeDirectory}/nixos-config/home";

  home_dots_symlinks = {
    "fish/config.fish" = ".config/fish/config.fish";
    "fish/functions" = ".config/fish/functions";

    "zed" = ".config/zed";
    "lazygit" = ".config/lazygit";
    "git/.gitconfig" = ".gitconfig";

    "agents/AGENTS.md" = [
      ".config/opencode/AGENTS.md"
      ".claude/CLAUDE.md"
    ];
    "agents/rules" = [
      ".agents/rules"
      ".claude/rules"
    ];
    "agents/skills/context7-mcp" = ".claude/skills/context7-mcp";
    "agents/skills/plan-task" = ".claude/skills/plan-task";
    "agents/skills/delegate" = ".claude/skills/delegate";
    "agents/skills/find-references" = ".claude/skills/find-references";
    "agents/skills/web-research" = ".claude/skills/web-research";
    "agents/skills/modular-programming" = ".claude/skills/modular-programming";
    "agents/skills/engine-docs" = ".claude/skills/engine-docs";
    "agents/skills/unslop" = ".claude/skills/unslop";
    "agents/skills/Short" = ".claude/skills/Short";
    "agents/skills/Middle" = ".claude/skills/Middle";
    "agents/skills/Long" = ".claude/skills/Long";
  };

  mkHomeDotsLinks = lib.concatMapAttrs (
    src: targets:
    lib.listToAttrs (
      map (target: {
        name = target;
        value.source = config.lib.file.mkOutOfStoreSymlink "${home_dots}/${src}";
      }) (lib.toList targets)
    )
  ) home_dots_symlinks;
in
{
  imports = [
    ./alacritty.nix
    ./btop.nix
  ];

  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "26.05";

  home.file = mkHomeDotsLinks;
}
