# Contributing to Breeze

A small example, a clearer diagnostic or a documentation correction is a good first contribution. For a language change, start an issue with a short program and its expected behavior. Report vulnerabilities through the [private reporting process](SECURITY.md).

## Build a checkout

Fork the repository, clone your fork and create a branch from `main`. Follow the [platform instructions](docs/cli-reference.md#build-on-macos-linux-or-windows) for Clang and any game dependencies. From the repository root, choose one build command.

| Host | Command |
|---|---|
| macOS | `./scripts/build_macos.sh` |
| Linux | `./scripts/build_linux.sh` |
| Windows with MSYS2 CLANG64 | `.\scripts\build_windows.ps1` |

Use the checkout compiler for development. On Windows use `.\brz.exe` for `./brz`.

## Find your way around

| Directory | Contents |
|---|---|
| [compiler](compiler/) | Self-hosted front end, code generators, CLI and language server. Start at [main.brz](compiler/main.brz). |
| [runtime](runtime/) | Native runtime, platform bindings and export templates |
| [std](std/) | Standard modules embedded in the compiler |
| [bootstrap](bootstrap/) | Portable LLVM snapshots, verification script and historical compatibility tools |
| [scripts](scripts/) | Build, install and development scripts |
| [tests](tests/) | Fixtures, regression suites, Unity harness and benchmarks |
| [benchmarks](benchmarks/) | [Performance workloads and comparison harness](docs/performance.md) |
| [examples](examples/) | Runnable programs and game assets |
| [vscode-breeze](vscode-breeze/) and [unity](unity/) | Editor integration and Unity importer |
| [docs](docs/) | Language and toolchain references |

## Make and test a change

Keep compiler features in Breeze. Use four spaces, descriptive names and explicit parameter types. Prefix intentionally unused bindings with `_`. For a bug fix, include the smallest input that failed before the fix. For a feature, show how it works and how invalid input is diagnosed.

Rebuild after changing compiler sources or embedded files. Use the relevant file path in the first command.

```sh
./brz fmt examples/AsyncDemo.brz
./brz fmt --check .
./brz lint .
./brz check examples
./brz test
```

Formatting writes in place unless you pass `--check`. Review the diff. Lint reports warnings on standard output, and CI expects no warnings. The native smoke tests run games headlessly. To run a single test, use `./brz test tests/recursive.brz`.

## Verify self-hosting

On macOS or Linux with Clang, POSIX shell utilities and `shasum`, run the following from the root.

```sh
./bootstrap/build.sh
cmp brz-stage2 brz-stage3
cmp brz-stage2.ll brz-stage3.ll
```

The script already performs both comparisons. A successful run installs Stage 3 as `./brz` and refreshes [bootstrap/brz.ll](bootstrap/brz.ll). Include that snapshot when compiler or embedded source changes require it. Preserve [the 0.6 seed](bootstrap/seed06.ll). Keep local binaries, stage files and generated exports out of Git.

For full release verification on macOS run `./tests/release.sh`. This repeats the bootstrap, runs regressions against both stages and benchmarks MiniTokenizer. See [test prerequisites](docs/cli-reference.md#rebuilding-and-verification) for Python, Node, Unity 6, wasm-ld and native libraries. The legacy seed test checks the diagnostic for a missing Rust compiler. These test tools are separate from the normal compiler build.

Run `python3 tests/test08.py` for native memory stress, including compilation with a low allocation threshold. CI builds and runs native code on macOS, Ubuntu and Windows. Windowed smoke tests use headless simulation.

## Open a pull request

Explain the behavior change, link related issues and list the targets and commands you tested. Call out checks you could not run. Keep unrelated formatting or generated outputs out of the diff. Update the [language guide](docs/language-guide.md) or [CLI reference](docs/cli-reference.md) when behavior changes.
