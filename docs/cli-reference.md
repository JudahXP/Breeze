# CLI reference

Run these examples from the checkout after building for your platform. Use `brz` in place of `./brz` after installation. Run `brz --help` for usage.

## Install Breeze 0.8

From an extracted release or checkout, run one command after installing the toolchain for your platform below. No admin access is needed for the installer itself.

| Platform | Command |
|---|---|
| macOS or Linux | `sh scripts/install.sh` |
| Windows PowerShell | `.\scripts\install.ps1` |

The installer builds a native compiler, places it under `~/.breeze/bin`, installs runtime and standard library sources under `~/.breeze`, and copies the VS Code extension to `~/.vscode/extensions/vscode-breeze`. It adds the bin directory to the user's shell profile or Windows user PATH. Restart the shell and reload VS Code. Unix accepts `BREEZE_HOME` for a different installation prefix. PowerShell accepts `-Prefix` and `-MsysRoot`. Package downloads always use the home directory. Reinstalling replaces the installed Breeze files.

## Build on macOS, Linux or Windows

The [portable bootstrap](../bootstrap/brz.ll) contains the self-hosted compiler with the host triple and layout omitted. Each script links it with [the C runtime](../runtime/breeze_rt.c), then uses that compiler to rebuild `compiler/main.brz` for the current host. Use a recent Clang with LLVM opaque pointers and the `memory(...)` attribute (Clang 17+ recommended). The scripts replace the local `brz` or `brz.exe`. Console builds and browser or Unity exports need no SDL installation.

Install SDL2_mixer for native audio and libcurl with WebSocket headers (7.86 or later, preferably 8.x) for std/net. Check that the linked curl build enables ws and wss for WebSocket clients. On macOS Breeze looks for Homebrew curl before the system library. These libraries are optional for programs that do not use those features.

### macOS ARM64 and x64

Install Apple's command line tools. To build the native showcases, install the SDL packages for your Mac's architecture. The original 2D games still use Cocoa on macOS.

```sh
brew install pkg-config sdl2 sdl2_image sdl2_ttf sdl2_mixer curl
./scripts/build_macos.sh
./brz run examples/Vortex3D.brz
```

### Linux x64 and ARM64

On recent Ubuntu or Debian systems use the following packages. Check `clang --version` and put a recent Clang on PATH. Windowed apps need an OpenGL display.

```sh
sudo apt install clang build-essential pkg-config libsdl2-dev libsdl2-image-dev libsdl2-ttf-dev libgl1-mesa-dev fonts-dejavu-core libsdl2-mixer-dev libcurl4-openssl-dev git
./scripts/build_linux.sh
./brz run examples/SpriteRunner.brz
```

### Windows x64

Use MSYS2 CLANG64. In its CLANG64 terminal, install the toolchain and game libraries.

```sh
pacman -S --needed mingw-w64-clang-x86_64-clang mingw-w64-clang-x86_64-pkgconf mingw-w64-clang-x86_64-SDL2 mingw-w64-clang-x86_64-SDL2_image mingw-w64-clang-x86_64-SDL2_ttf mingw-w64-clang-x86_64-SDL2_mixer mingw-w64-clang-x86_64-curl git tar diffutils findutils
```

From PowerShell in the Breeze folder, run the script. Pass `-MsysRoot D:\msys64` for a custom location. In subsequent shells keep the CLANG64 bin directory first on PATH, followed by MSYS2 usr\bin for sh and coreutils. The SDL DLLs must be available when running games.

```powershell
.\scripts\build_windows.ps1
.\brz.exe run examples/hello.brz
.\brz.exe run examples/Vortex3D.brz
```

### Native targets and optimization

Native builds use `-O3` by default. For a native executable, `brz build main.brz --lto` requests link-time optimization. It requires an LTO-capable linker. Choose one optimization flag per build. `--debug` and `-O0` disable optimization and pass `-g` to Clang. Breeze source-level debug mapping is still unavailable. Use `--target auto` for the host, or specify `macos-arm64`, `macos-x64`, `linux-x64`, `linux-arm64` or `windows-x64`. The compiler selects a [triple and data layout](../compiler/targets.brz) for each. Use native toolchains for complete links. Cross-linking also needs the target SDK, linker and any target libraries.

```sh
./brz run examples/hello.brz --debug
./brz build examples/hello.brz --target linux-arm64 --emit-llvm -o build/arm.ll
./brz build examples/Vortex3D.brz --target windows-x64 --emit-object -o build/game.obj
```

Object emission compiles the program only. The object still needs a matching runtime at link time. The 0.8 checks emit all five native object formats and exercise native programs on Apple Silicon, Intel macOS via Rosetta, Linux x64 and Windows x64. The CI game tests run headlessly. Physical window and input tests on Linux and Windows and execution on Linux ARM64 remain separate checks.

### System-library builds

`brz build file.brz --portable` selects system audio and HTTP. The compiler also chooses fallbacks when the corresponding development dependencies cannot be detected. This is useful when distributing a binary to machines without SDL2_mixer or libcurl.

| Platform | Audio | HTTP |
|---|---|---|
| macOS | AudioToolbox | CFNetwork |
| Linux | System ALSA via libasound.so.2 | POSIX sockets, plain HTTP only |
| Windows | WinMM | WinHTTP |

The fallback mixer accepts mono or stereo PCM16 WAV. Use SDL2_mixer for OGG or MP3. The Linux HTTP fallback rejects HTTPS and chunked responses. WebSockets require WebSocket-enabled libcurl. The optional SDL graphics backend still requires its graphics libraries. System fallbacks are selected at build time.

## Running programs

```sh
./brz --version
./brz run examples/hello.brz
./brz run examples/Pulse.brz
./brz build examples/MiniTokenizer.brz
./build/MiniTokenizer examples/hello.brz
./brz run examples/MiniTokenizer.brz -- examples/Pulse.brz --count
./brz web examples/Arena/Game.brz -o build/Arena.html
./brz unity examples/Arena/Game.brz -o build/Arena.cs
./brz test
```

`run` and `build` default to native. `--native` remains valid. A build writes an executable and readable LLVM IR under build/. Use `-o` for a custom destination and `--` before arguments to a program. Output files are replaced. `brz test` runs the repository's native smoke tests. `brz test file.brz` runs an individual test program and propagates its exit status.

The [MiniTokenizer](../examples/MiniTokenizer.brz) recognizes identifiers, integers, strings, comments and symbols. Compare its generated IR in `build/MiniTokenizer.ll` with the compiler's own [lexer](../compiler/lexer.brz).

### Developer commands

| Command | Behavior |
|---|---|
| `brz check PATH` | Type-check a file or directory without writing binaries. Build separately to check target-specific restrictions. |
| `brz fmt PATH` | Rewrite source spacing in place. Review the diff before committing. |
| `brz fmt --check [PATH]` | Check without writing. Defaults to the current directory and fails on the first difference. |
| `brz lint PATH` | Flag unused bindings, statements after a return or throw and whitespace issues. Warnings go to standard output. The lexical check counts top-level names across the selected files, so unrelated names can hide warnings. |
| `brz doc PATH` | Generate API.md in the current directory from declarations and preceding comments. |
| `brz bench FILE [-- args]` | Compile once, warm up once and report min, median and max of seven timed launches. |
| `brz doctor` | Inspect tools, pkg-config entries and Clang object support. A successful object probe does not establish that the full SDK is installed. |

Reload the VS Code extension with the 0.8 compiler. Module names appear in completions. Try the `gcstats`, `buffer` and `rng` snippets. The CLI now prints source context and hints for type mismatches (BZ1002) and unknown variables (BZ1003).

## Create and develop a project

```sh
brz new Echo --template game
cd Echo
brz test tests/smoke.brz
brz run
brz dev src/main.brz
```

Choose `cli` (default), `game` (Pulse), or `3d` (Vortex3D). Each project includes a manifest, entry point, assets folder, smoke test and Git ignore file. The templates use the same syntax as the examples.

`brz dev` checks source and manifest files every 250 ms under the nearest project root or source directory. It rebuilds the program's LLVM module in debug mode, reuses a cached native runtime object for the same feature set and restarts the process after a successful link. A bad edit leaves the previous process running. Save a source file after changing an asset. Ctrl+C ends the session. In-memory state resets on restart. Use `save_data` for persistent progress.

Uncaught native exceptions include up to 64 call sites. For example, a failed index read inside a function can produce the following trace.

```text
list index out of bounds
  at sample.brz:3 in f_bad
  at sample.brz:5 in event_start
```

This uses compiler-emitted runtime locations for Breeze errors, including throws, invalid indexing and unexpected none values. It is separate from DWARF and does not symbolize arbitrary OS crashes. Caught errors still carry the original text.

### Packages

From the project root, use `brz add ../helpers` or `brz add owner/helpers`. The latter resolves a GitHub repository using Git over HTTPS. Packages expose `src/lib.brz`, `lib.brz` or `src/main.brz` in that order. Prefer declarations without a start event. Use `import "helpers"` at the top of the program.

- Install Git and tar first. A local dependency is snapshotted by Git tree hash. A remote dependency is pinned to its Git commit.
- Keep `[dependencies]` at the end of the simple `breeze.toml` manifest. The package name matches its directory or repository. Commit both the manifest and `breeze.lock`.
- Run `brz install` in a fresh checkout to restore missing packages in `~/.breeze/packages/`. Keep local sources at the same relative paths. Run `brz add` again to update a pin.
- Only direct dependencies are resolved. Use relative imports inside packages. Imports share one namespace. Review package code before running it, since Breeze programs have native file and process access.

## VS Code and brz lsp

Copy [vscode-breeze](../vscode-breeze/) into your user extensions directory as a folder, then run **Developer: Reload Window**. On macOS, from this repository, run

```sh
mkdir -p ~/.vscode/extensions
cp -R vscode-breeze ~/.vscode/extensions/
```

Open a .brz file, check that the language mode says Breeze, and use **Insert Snippet** for start, update, collide, class or fn. Set **Breeze: Compiler Path** in User Settings to the absolute path of the trusted `brz` executable, or put `brz` on PATH. Reload the window after changing these settings.

The extension launches `brz lsp` over stdio without npm dependencies. It sends full text on edits. The server uses the compiler for diagnostics and offers completions, hover and definitions across relative imports. Type a dot after a named string, collection, vector or object to see members. The server reports the first compiler error per project and checks target-independent language rules. Build for your chosen target to check platform availability. Symbol lookup is best for distinct names and simple receivers. Shadowed names and complex chained expressions can give incomplete results.

## Rebuilding and verification

The locally built compiler can build another compiler directly. This path requires Clang and the SDK. It does not use the historical bootstrap tools.

```sh
./brz build compiler/main.brz -o build/rebuilt
cmp brz build/rebuilt
```

Identical executable bytes depend on the same toolchain, target and runtime sources. The linker uses a stable final output name for the embedded macOS ad hoc signature. LLVM modules use a stable source filename so that the ELF file symbol is independent of the output path. The build never patches either binary for comparison.

Run `bootstrap/build.sh` to rebuild from the [0.6 LLVM snapshot](../bootstrap/seed06.ll) taken from commit d72c0bb. Clang links the snapshot and C runtime as a stage 0 seed. Each following stage compiles the current Breeze sources. The historical Python and Rust seed tools are no longer on the bootstrap path.

| Stage | Builder | Result |
|---|---|---|
| 1 | brz-stage0 and Clang | brz-stage1.ll and brz-stage1 |
| 2 | brz-stage1 and Clang | brz-stage2.ll and brz-stage2 |
| 3 | brz-stage2 and Clang | brz-stage3.ll and brz-stage3 |

The script checks both pairs with `cmp` before installing Stage 3 as `./brz`. It leaves the intermediates locally for inspection.

Run `tests/release.sh` for both stages' full development suites. Python orchestrates the regression tests. Install wasm-ld for the direct WebAssembly checks. The network tests use local loopback sockets and the audio tests use the SDL dummy driver. The development server tests need POSIX process groups. Node checks the exported JavaScript, and the Unity 6 compiler validates C# and the editor importer with warnings treated as errors. Set UNITY_SCRIPTING to the editor's Unity.app/Contents/Resources/Scripting directory when using another installation. The importer harness simulates editor callbacks. It does not exercise Unity Play Mode. The native tests use BRZ_HEADLESS_FRAMES for deterministic simulation. Set BRZ_WINDOW_FRAMES to a positive integer for a bounded graphical run.

Run `python3 tests/benchmark.py` after building MiniTokenizer. It times one warmup and seven measured runs on 100 copies of Pulse, including process startup and excluding compilation. The benchmark checks for 270,400 input bytes and 64,900 tokens.

### MiniTokenizer results

| Backend | Median wall time |
|---|---:|
| 0.3 Rust, historical reference | 49.58 ms |
| 0.4 LLVM, local baseline | 72.24 ms |
| 0.5 LLVM, local baseline before the upgrade | 40.91 ms |
| 0.6 LLVM, local release suite | 36.15 ms |
| 0.7 LLVM, local release suite | 11.59 ms |
| 0.8 LLVM, local release suite | 6.37 ms |

The 0.8 clean-export release run measured **6.37 ms**. On the same machine, `brz bench examples/MiniTokenizer.brz` reported **9.49 ms** median including shell invocation and redirection. See [native performance](performance.md) for the separate cross-language comparisons and memory workloads.

The 0.7 release harness measured **11.59 ms**. The standalone `brz bench examples/MiniTokenizer.brz` command measured **15.66 ms** median (15.33 ms minimum and 17.95 ms maximum). Its timing includes shell launch and output redirection. Both runs used 270,400 bytes and 64,900 tokens. The full output matched 0.6 byte for byte. The updated tokenizer scans byte offsets and slices the source at token boundaries. Both compiler and example changed, so this comparison covers the complete workload. Timing depends on the machine and load.

[Back to Breeze](../README.md)
