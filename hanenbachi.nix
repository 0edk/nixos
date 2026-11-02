{
  lib,
  anki-utils,
  pkgs,
}:
anki-utils.buildAnkiAddon (finalAttrs: {
  pname = "hanenbachi";
  version = "0.1";
  src = ./hanenbachi;
  meta = {
    description = "Beemind cards added";
    homepage = "https://www.beeminder.com/edk/gedanki";
  };
})
