# upwell-http

The HTTP protocol of the [Upwell](https://github.com/upwell-rs/upwell) application
framework: controllers, route DI extractors, the serve loop, generated clients, OpenAPI, and
WebSocket JSON and STOMP messaging.

| Crate | Purpose |
|---|---|
| [`upwell-axum`](crates/axum) | Controllers, route extractors, serve loop, clients, OpenAPI |
| [`upwell-axum-macros`](crates/axum-macros) | `#[controller]`, `#[handlers]` and the route attributes |
| [`upwell-axum-json-ws`](crates/axum-json-ws) | JSON request/reply over WebSocket |
| [`upwell-axum-stomp`](crates/axum-stomp) | STOMP 1.2 over WebSocket (see [docs/stomp.md](docs/stomp.md)) |
| [`upwell-example-http`](examples/http) | An end-to-end example server and browser client |

> **Status: pre-release.** These crates were split out of
> [`upwell-rs/upwell`](https://github.com/upwell-rs/upwell) with their history (`git filter-repo`;
> upwell issue references in commit messages are rewritten to `upwell-rs/upwell#N`). The core
> crates they build on are git dependencies pinned by `rev` until core `1.0.0-pre.1` is
> published, so nothing here is published yet.

Depend on the `upwell` facade and on `upwell-axum` directly: generated code names core items
through `::upwell`.

## Development

```sh
cp .env.example .env     # commit identity, loaded by mise
just check               # fmt, clippy, nextest, doctests
```

`just test` needs the nextest version pinned in `.config/nextest.toml`. See [AGENTS.md](AGENTS.md)
for the contribution rules and [CHANGELOG.md](CHANGELOG.md) for what changed.

## License

MIT, see [LICENSE-MIT](LICENSE-MIT).
