# vdeploy as a Nix package, built from Cargo.lock alone (no generated
# Cargo.nix). build.rs compiles src/*.vlt with Voltaic as a library, so no
# voltaic binary is needed here. vdiff and nix-store-core come from crates.io
# (id_vdiff, id_vstore) and are vendored from Cargo.lock.
{
  lib,
  rustPlatform,
  git,
  gnupg,
}: let
  manifest = (lib.importTOML ../Cargo.toml).package;
in
  rustPlatform.buildRustPackage {
    pname = manifest.name;
    inherit (manifest) version;

    src = lib.fileset.toSource {
      root = ../.;
      fileset = lib.fileset.unions [
        ../Cargo.toml
        ../Cargo.lock
        ../build.rs
        ../src
        # GH-221: the pinned GitHub key (the dotfiles feature's trustedSigningKeys),
        # and the signature tests' data (a real GitHub-signed commit, another GitHub key).
        ../keys
        ../testdata
      ];
    };

    cargoLock.lockFile = ../Cargo.lock;

    # rusqlite (through vdiff and nix-store-core's db) builds its bundled SQLite.
    # nixpkgs' cargoUseSystemLibs hook would have it link a system libsqlite3 that
    # is not among the build inputs (`ld: cannot find -lsqlite3`); build the
    # bundled sources instead.
    dontCargoUseSystemLibs = true;

    # The source and dotfiles tests run real git on scratch repositories under
    # $TMPDIR; git wants a HOME it can read. The signature tests run gpgv (and
    # gpg --dearmor to make their keyrings, as the dotfiles feature does).
    doCheck = true;
    nativeCheckInputs = [git gnupg];
    preCheck = ''
      export HOME="$TMPDIR"
    '';

    meta = {
      inherit (manifest) description;
      homepage = manifest.repository;
      license = lib.licenses.mit;
      mainProgram = "vdeploy";
      platforms = lib.platforms.linux;
    };
  }
