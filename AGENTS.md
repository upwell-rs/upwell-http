When you need to commit anything use `mise exec -- git <command>` in order to load the correct git profiles via mise.

## What this repository is

The HTTP protocol of Upwell, split out of [upwell-rs/upwell](https://github.com/upwell-rs/upwell)
with its history: `upwell-axum`, `upwell-axum-macros`, `upwell-axum-json-ws` and
`upwell-axum-stomp`, plus `examples/http`. The core crates (`upwell-app`, `upwell-di`,
`upwell-core`, ...) are git dependencies pinned by `rev` in the root `Cargo.toml` until core
`1.0.0-pre.1` is published, never to a moving branch; bump every `rev` together. Every crate
inherits `publish = false` from the workspace until then. Issue numbers in old commit messages
refer to upwell-rs/upwell.

Generated code names core items through `::upwell`, so users depend on the `upwell` facade and on
`upwell-axum` directly.

## Changelog and releases

- `CHANGELOG.md` is hand-written in Keep a Changelog form and starts at `## [Unreleased]`. Add an
  entry there with each user-visible change. A release (release-flow, `release-plz.toml`) only
  adds the version heading, so commit messages never reach the changelog. The `crates/*/CHANGELOG.md`
  files are the history from before this repository existed; leave them alone.
- Versions continue from the published `0.20.0` of the upwell crates. Never edit the version by
  hand: the release PR sets it.

## GitHub delivery workflow

- **PR ownership.** The project owner reviews, approves, and merges pull requests. Agents must never
  merge a pull request, even when CI and automated review are green.
- **Completion gate.** Do not consider a feature or issue complete until automated review explicitly
  reports that no issues remain.
- **Review conversations.** After addressing a review finding, resolve its GitHub review conversation.
- **Early tracking PRs.** When starting an epic, immediately create its branch and tracking pull
  request so progress and automated review are visible as work is added. Apply the same workflow to a
  `release/<version>` branch once it has a diff to its base branch.
- **Branch names.** Prefer `<branch-type>/<epic-or-module>/<issue-or-feature>/<optional-additional-path>`.
  Examples: `feat/axum/12/middleware` and `fix/stomp/20/heartbeat`.
- The default branch is `master`. While a release branch is open, pull requests target it.

## Before every commit / PR

- **Format.** Run `cargo fmt --all` (`just fmt`) before committing. A PR with unformatted code is blocked
  (`cargo fmt --all -- --check` must pass) — CI enforces it, so never push without it.
- **Lint.** `cargo clippy --workspace --all-targets --all-features` must be warning-free (this is
  the CI invocation — reproduce failures with it, not a per-crate clippy).

## Standard tests

- Run `just test` for the nextest run with every feature, then `just test-doc` for the doctests;
  nextest does not execute them. `just check` runs every gate.
- Run `just test-config` after changing nextest profiles or resource groups.
- Do not enable retries in repository test commands. Intermittent failures must remain visible.

## Test layout

Test modules always live in their own file, never inline in an impl file. For a module `foo`
(`foo.rs` or `foo/mod.rs`), declare `#[cfg(test)] mod tests;` in the module and put the tests in a
sibling `foo/tests.rs` (a `foo.rs` file may keep its `foo/tests.rs` submodule without becoming
`foo/mod.rs`). This keeps impl files clean and avoids the `clippy::items_after_test_module` lint.
Most modules with tests therefore gain a `<module>/tests.rs` file.

## Code organization

- Apply the boy-scout rule when touching code: improve nearby structure rather than adding to an
  already difficult file or function.
- Treat files around 400 lines as a strong decomposition signal, not a hard limit. Split large files
  into cohesive directory modules when practical.
- Keep functions small enough to understand independently. Extract reusable logical steps instead of
  extending long orchestration functions.
- Put substantial feature-gated concerns in dedicated cfg-gated modules rather than scattering many
  item-level `cfg` attributes through a large shared module.
- When an issue is discovered outside the immediate change, fix it if the change is low-risk and can
  be verified without regressions. Otherwise record a concrete, discoverable follow-up for future
  work rather than silently ignoring it.
