# Changelog

## 0.1.3 - 2027-01-02

### Fixes and other changes

- chore(deps): bump 4 dependencies to their latest releases (#7) (d863e82)

## 0.1.2 - 2027-01-02

### Fixes and other changes

- chore(deps): bump 4 dependencies to their latest releases (#5) (dd8af48)

## 0.1.1 - 2026-12-30

- fix(attest): a missing record is never a final verdict; ask again at every poll
  (Industrial/nixos-dotfiles#776) (#1). A record still missing when `--attest-wait`
  ends is awaited: asked for once per poll until it arrives or main moves on. Enforce
  holds the switch (plan action `awaiting`) and applies it when the record verifies;
  only a record that is there and fails a check is refused. Warn no longer counts a
  missing record as a failure. New metrics `vdeploy_attest_awaiting` and
  `vdeploy_attest_verified_late_total`.

## 0.1.0 - 2026-12-29

First version in its own repository: extracted from
[nixos-dotfiles](https://github.com/Industrial/nixos-dotfiles) `rust/tools/vdeploy`
with its history. The binary is still `vdeploy`.

Voltaic 3.1.0 (from 0.3.0). `src/*.vlt` is the Voltaic 3 surface, produced by
`voltaic lift` from the Rust that Voltaic 0.3.0 generated, gated on building
the same Rust: the program and its tests are unchanged. What lift could not
spell in Voltaic 3 (struct updates, `effect!` blocks, traits, the test
modules) it kept in `rust` blocks; rewriting those idiomatically is follow-up
work. vdiff and nix-store-core come from crates.io (id_vdiff, id_vstore).
