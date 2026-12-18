# Breeze changelog

## v0.8.0

- Indexed larger native maps while retaining key order. Added packed numeric lists, a fast path for known member offsets and fused text slicing with prefix concatenation.
- Added tracing at allocation-sensitive loops, including suspended tasks and callbacks, plus [native memory controls](docs/performance.md) and [RuntimeDemo](examples/RuntimeDemo.brz).
- Added optional `--lto`, simpler scalar loops, source-context diagnostics, module completions and VS Code snippets.
- Expanded the standard library with seeded random streams, filled buffers, a stopwatch, tweening, color, collision, keyboard, system, process and HTTP helpers.
- Added [reproducible benchmarks](benchmarks/run.py), native Linux and Windows CI jobs and collector stress checks.

## v0.7.0

- Added native scalar types, constants, tuple destructuring, structs, single-parameter generics, interfaces, inheritance and callbacks.
- Introduced async functions, timers, native C calls and direct WebAssembly output with a browser host.
- Added standard library modules, diagnostics, formatting, linting, API documentation and benchmarks. `brz fmt --check` verifies formatting without writing.
- [MiniTokenizer](examples/MiniTokenizer.brz) reached **11.59 ms** median for 64,900 tokens on the release machine, down from 36.15 ms. Both the compiler and tokenizer changed. See the [benchmark notes](docs/cli-reference.md#minitokenizer-results).

## v0.6.0

- Added audio, JSON, networking, package installation and live development with `brz dev`.
- Demonstrated rhythm gameplay and high scores in [NeonSynth](examples/NeonSynth.brz) and networking in [NetChat](examples/NetChat.brz).

## v0.5.0

- Introduced the portable LLVM bootstrap and five native target configurations.
- Added 3D drawing and sprites, with [Vortex3D](examples/Vortex3D.brz) and [SpriteRunner](examples/SpriteRunner.brz).

## v0.4.0

- Rewrote the compiler in Breeze and began emitting LLVM IR directly. The three-stage self-hosting bootstrap checks that Stages 2 and 3 produce identical binaries and IR.
- Added the macOS Cocoa runtime, recursive types, tagged enums and error handling.

## v0.3.0

- Added native builds through Rust, modules, typed collections, editor language services and the multi-file [Arena](examples/Arena/) project.

## v0.2.0

- Added classes, custom events and physics helpers. [Pulse](examples/Pulse.brz) demonstrates jumping and collisions.

## v0.1.0

- Introduced event-driven `.brz` scripts, functions, loops and console programs, with browser and Unity game exports.
