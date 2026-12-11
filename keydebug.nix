{
  lib,
  anki-utils,
  pkgs,
}:
anki-utils.buildAnkiAddon (finalAttrs: {
  pname = "keydebug";
  version = "0.1";
  src = ./keydebug;
  meta = {
    description = "Custom debug console shortcut Ctrl+Alt+D";
  };
})
