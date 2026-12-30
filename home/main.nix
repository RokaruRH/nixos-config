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

    "Agents/AGENTS.md" = [
      ".config/opencode/AGENTS.md"
      ".claude/CLAUDE.md"
    ];
    "Agents/rules" = [
      ".agents/rules"
      ".claude/rules"
    ];
    "Agents/skills/context7-mcp" = ".claude/skills/context7-mcp";
    "Agents/skills/plan-task" = ".claude/skills/plan-task";
    "Agents/skills/delegate" = ".claude/skills/delegate";
    "Agents/skills/find-references" = ".claude/skills/find-references";
    "Agents/skills/web-research" = ".claude/skills/web-research";
    "Agents/skills/modular-programming" = ".claude/skills/modular-programming";
    "Agents/skills/engine-docs" = ".claude/skills/engine-docs";
    "Agents/skills/unslop" = ".claude/skills/unslop";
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
