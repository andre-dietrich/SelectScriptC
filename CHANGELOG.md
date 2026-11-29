# Change Log
All notable changes to this project will be documented in this file. This change log follows the conventions of [keepachangelog.com](http://keepachangelog.com/).

## [0.2.0] - unreleased
### Changed
- Clojure 1.8 -> 1.12, tools.cli 0.3.5 -> 1.1, JNA 4.4 -> 5.15,
  ANTLR 4.5.3 -> 4.13.2 (parser regenerated), Java 11+ is required
- removed unused dependencies (data.json, antlr4 tool, proto-repl, lein-shell)
- grammar rule `yield` renamed to `yield_s2`, `yield` is a restricted
  identifier in current Java versions
- `make antlr` downloads the ANTLR tool, `make test` builds the VM and runs the
  tests, `make patch-vm` applies the VM fixes from `patches/`

### Fixed
- `vm:prog` converted bytes > 127 with `255 - x` instead of `x - 256`
- VM fixes in `patches/` (see README)
- `vm_size()` crashed for programs with procedures without an info string

### Performance
- VM built with `-O2`, inlined `dyn_free` fast path, less realloc churn for
  lists: the VM is 2.1-2.5x faster (see `bench/`)
