{
  lib,
  anki-utils,
  fetchFromGitHub,
  pkgs,
}:
anki-utils.buildAnkiAddon (finalAttrs: {
  pname = "spoken-words";
  version = "80b8137";
  src = fetchFromGitHub {
    owner = "0edk";
    repo = "spoken-words";
    rev = finalAttrs.version;
    hash = "sha256-BkuGEgcpgXB47fLPs1f5eShx6fBkp7l/+26BSQGdvs8=";
    fetchSubmodules = true;
  };
  meta = {
    description = "Mine sentences into comprehensive notes";
    homepage = "https://github.com/0edk/spoken-words";
    license = lib.licenses.agpl3Plus;
  };
  postPatch = ''
    substituteInPlace gui.py audio_slider.py --replace-fail "import numpy as np" "import sys; sys.path.insert(0, \"${pkgs.python3Packages.numpy}/${pkgs.python3.sitePackages}\"); import numpy as np"
    substituteInPlace gui.py --replace-fail 'shutil.which("ffmpeg") or "ffmpeg"' '"${lib.getExe pkgs.ffmpeg}"'
  '';
})
