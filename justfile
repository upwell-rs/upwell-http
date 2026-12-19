nextest_version := "0.9.152"

# Run every gate CI runs.
check: fmt-check lint test test-doc

# Format the workspace.
fmt:
    cargo fmt --all

# Fail if the workspace is not formatted.
fmt-check:
    cargo fmt --all -- --check

# Clippy as CI runs it.
lint:
    cargo clippy --workspace --all-targets --all-features --locked -- -D warnings

# Every test binary (the compile-fail UI suite included), with the pinned nextest.
test:
    #!/usr/bin/env bash
    set -euo pipefail

    nextest_version="$(cargo nextest --version)"
    [[ "$nextest_version" == "cargo-nextest {{ nextest_version }} "* ]]
    cargo nextest run --workspace --all-features --locked

# Doctests (nextest does not run them).
test-doc:
    cargo test --doc --workspace --all-features --locked

# Check the nextest profiles and test groups.
test-config:
    #!/usr/bin/env bash
    set -euo pipefail

    cargo nextest show-config version
    cargo nextest show-config test-groups --workspace --all-features --locked >/dev/null
