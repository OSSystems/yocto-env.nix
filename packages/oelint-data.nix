{ lib, pkgs }:

let
  ps = pkgs.python3Packages;
  oelint-parser = import ./oelint-parser.nix { inherit lib pkgs; };
in
ps.buildPythonPackage (finalAttrs: {
  pname = "oelint-data";
  version = "1.7.0";
  pyproject = true;

  src = pkgs.fetchFromGitHub {
    owner = "priv-kweihmann";
    repo = "oelint-data";
    tag = finalAttrs.version;
    hash = "sha256-X3T6lMAfDoG+U2ri53Eiwi+Q+0SlKzni62IVPbd6HSw=";
  };

  build-system = [ ps.setuptools ];

  dependencies = [ oelint-parser ];

  pythonImportsCheck = [ "oelint_data" ];

  doCheck = false;

  meta = {
    description = "Data for oelint-adv";
    homepage = "https://github.com/priv-kweihmann/oelint-data";
    changelog = "https://github.com/priv-kweihmann/oelint-data/releases/tag/${finalAttrs.version}";
    license = lib.licenses.bsd2;
    platforms = lib.platforms.linux;
  };
})
