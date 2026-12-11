{ config, pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    fastfetch
    (let
      anki' = anki.withAddons [
        (callPackage ./yukogurafu.nix {})
        (callPackage ./spoken-words.nix {})
        (callPackage ./hanenbachi.nix {})
        (callPackage ./keydebug.nix {})
      ];
    in
    symlinkJoin {
      name = "anki-with-multimedia";
      paths = [ anki' ];
      nativeBuildInputs = [ makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/anki \
          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ qt6.qtmultimedia ]}
      '';
    })
    typst
    lynx
    libqalculate
  ];
  services.syncthing = {
    enable = true;
    openDefaultPorts = true;
    user = "edk";
    configDir = "/home/edk/.config/syncthing";
    settings = {
      devices = {
        "edge" = { id = "UDRQ52R-TFG6GYX-BEOU5UU-3CD5LV7-46WCWJT-57LAIRB-BY2P56D-4OP2DAU"; };
      };
      folders = {
        "targeted" = {
          path = "/home/edk/perennial/targeted_notes";
          devices = [ "edge" ];
        };
      };
    };
  };
}
