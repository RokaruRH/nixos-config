# Claude Code 2.1.355: в nixpkgs пока 2.1.337.
# Пакет nixpkgs принимает manifest — подменяем версию и хеш claude.zst.
# Убрать, когда nixpkgs догонит.
final: prev: {
  claude-code = prev.claude-code.override {
    manifest = {
      version = "2.1.355";
      platforms.linux-x64 = {
        binary = "claude.zst";
        checksum = "e0e4c62c5d9c9ae6b8c66104ab3dedca89d8b702fddd21a219a44e4a57a18426";
      };
    };
  };
}
