# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- The HTTP protocol (`upwell-axum`, `upwell-axum-macros`, `upwell-axum-json-ws`,
  `upwell-axum-stomp`) moved here from [upwell-rs/upwell](https://github.com/upwell-rs/upwell),
  with its history. The crates keep their names; depend on `upwell-axum` next to `upwell`. The
  earlier history is in `crates/*/CHANGELOG.md`.
