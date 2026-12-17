# Breeze 🌬️

A fast, self-hosted programming language with Skript-inspired readability, C#-style types, and direct LLVM native performance

[![Version v0.7.0](https://img.shields.io/badge/version-v0.7.0-007e87)](CHANGELOG.md)
[![MIT license](https://img.shields.io/badge/license-MIT-287745)](LICENSE)
[![macOS | Linux | Windows](https://img.shields.io/badge/platform-macOS%20%7C%20Linux%20%7C%20Windows-435065)](docs/cli-reference.md)
[![Self-hosted](https://img.shields.io/badge/self--hosted-Breeze-7451ac)](compiler/main.brz)
[![CI](https://img.shields.io/github/actions/workflow/status/JudahXP/Breeze/ci.yml?branch=main&label=CI)](https://github.com/JudahXP/Breeze/actions/workflows/ci.yml)

[Language guide](docs/language-guide.md) · [CLI reference](docs/cli-reference.md) · [Unity and Wasm](docs/unity-and-wasm.md) · [C interop](docs/c-ffi.md) · [Contributing](CONTRIBUTING.md)

## Why Breeze?

Write a command-line tool, a browser game or a Unity component in `.brz` files. Start with a single event and add types as your program grows.

- **Write the behavior directly.** Initialize in `on start:`, move in `on update:` and schedule work with `wait` and `every`.
- **Share code across projects.** Use static types, generic collections, structs, interfaces and `async`/`await`. Call native libraries with `extern "C"`.
- **Compile for your audience.** Generate native binaries through LLVM, export HTML5 or WebAssembly for browsers, or generate C# for Unity 6. [Target capabilities vary](docs/unity-and-wasm.md).
- **Measure real work.** [MiniTokenizer](examples/MiniTokenizer.brz) processed 64,900 tokens in **11.59 ms** median on the local v0.7.0 release run. See [method and results](docs/cli-reference.md#minitokenizer-results).

## Quickstart

Install Git and a recent Clang (17+ recommended) with your platform SDK. On Windows use MSYS2 CLANG64. See [platform setup](docs/cli-reference.md#build-on-macos-linux-or-windows) for packages, including SDL for games.

```sh
git clone https://github.com/JudahXP/Breeze.git
cd Breeze
```

Choose an installer or build in the checkout. Both compile Breeze from source.

| Platform | Install for your user | Build locally |
|---|---|---|
| macOS | `sh scripts/install.sh` | `./scripts/build_macos.sh` |
| Linux | `sh scripts/install.sh` | `./scripts/build_linux.sh` |
| Windows PowerShell | `.\scripts\install.ps1` | `.\scripts\build_windows.ps1` |

The installers also set up PATH and the VS Code extension. Restart your terminal, then try the following. For a local build use `./brz` or `.\brz.exe` in place of `brz`.

```sh
brz doctor
brz run examples/hello.brz
brz new MyGame --template game
cd MyGame
brz run
```

## Try Breeze

Save any one of these programs as `Demo.brz` and run `brz run Demo.brz`.

### Hello with a timer

```brz
on start:
    print "Hello, Breeze!"
    wait 100 ms
    print "Ready"

every 1 second:
    print "Go!"
    stop_timers()
```

### A native 2D game loop

Hold Space to move the square. Its speed stays in pixels per second as the frame rate changes.

```brz
let x = 0

on update:
    if held("space"):
        x += 240 * delta
    if x > 960:
        x = 0

on draw:
    clear("#101728")
    box(x, 250, 40, 40, "#60edd5")
```

### Call C from Breeze

```brz
extern "C" fn sqrt(x: double) -> double

on start:
    print sqrt(144)
```

For asynchronous HTTP, see [tasks and timers](docs/language-guide.md#async-work-waits-and-timers).

## CLI at a glance

| Command | Purpose |
|---|---|
| `brz new NAME` | Create a project with `--template cli`, `game` or `3d` |
| `brz run [FILE]` | Compile and run a file or project |
| `brz dev FILE` | Rebuild and restart on successful edits |
| `brz build [FILE]` | Build a native executable or use `--target wasm` |
| `brz web FILE` / `brz unity FILE` | Export HTML5 or a C# component |
| `brz check PATH` | Type-check without building |
| `brz fmt PATH` | Format in place, or use `brz fmt --check PATH` for verification |
| `brz lint PATH` | Report unused bindings, whitespace and unreachable code |
| `brz test [FILE]` | Run the native smoke suite or a test file |
| `brz bench FILE` | Time seven runs after a warmup |
| `brz doc PATH` | Generate `API.md` from declarations and comments |
| `brz add PACKAGE` / `brz install` | Pin or restore dependencies |
| `brz lsp` | Start the language server over standard input and output |
| `brz doctor` | Inspect local tools, libraries and target support |

## Games and demos

From the repository root, try `brz run examples/Pulse.brz`. To play in a browser, run `brz web examples/Pulse.brz -o build/Pulse.html` and open the generated file.

| Source | Try it |
|---|---|
| [NeonSynth](examples/NeonSynth.brz) | Hit the beat with Space and save a high score |
| [Vortex3D](examples/Vortex3D.brz) | Steer through 3D gates with A/D |
| [SpriteRunner](examples/SpriteRunner.brz) | Jump over rooftop vents with Space |
| [Arena](examples/Arena/Game.brz) | Catch gold squares in a multi-file game |
| [Pulse](examples/Pulse.brz) | Jump over barriers using collision events |
| [Slipstream](examples/Slipstream.brz) | Navigate gaps in a scrolling track |
| [AsyncDemo](examples/AsyncDemo.brz) | Combine timers, a generic stack and async scoring |
| [CInteropDemo](examples/CInteropDemo.brz) | Call the C math and string libraries |
| [WasmDemo](examples/WasmDemo.brz) | Compute a sum of squares with [direct Wasm output](docs/unity-and-wasm.md#direct-webassembly) |

## How Breeze builds itself

The [compiler](compiler/main.brz) is written in Breeze. It emits LLVM IR directly. Clang optimizes the IR and links the [native runtime](runtime/breeze_rt.c). A portable LLVM snapshot starts a fresh build without Python, Node or Rust.

Run `./bootstrap/build.sh` to start from the older 0.6 seed and compile the current sources three times. The script compares both the binaries and LLVM IR from Stages 2 and 3 byte for byte. [Read the bootstrap guide](docs/cli-reference.md#rebuilding-and-verification).

## Join in

[Contribute a fix or example](CONTRIBUTING.md) · [Read the changelog](CHANGELOG.md) · [Report a vulnerability privately](SECURITY.md)

Breeze is distributed under the [MIT License](LICENSE).
