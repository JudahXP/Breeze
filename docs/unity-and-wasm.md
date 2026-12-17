# Browser and Unity exports

## HTML5

Run `./brz web examples/Pulse.brz -o build/Pulse.html` and open the result in a browser. Press Space to jump. This exporter generates JavaScript and includes touch controls. Use explicit output paths to keep generated files under `build/`. Without `-o`, web and Unity exports go next to the source.

## Direct WebAssembly

```sh
./brz build examples/WasmDemo.brz --target wasm
```

Install LLD with `brew install lld` on macOS or install your distribution's LLVM LLD package. Make sure clang supports wasm32 and `wasm-ld` is on PATH. Open `build/WasmDemo.html` after building [WasmDemo.brz](../examples/WasmDemo.brz). It should print **338350**. The compiler emits `build/WasmDemo.wasm`, LLVM IR and an offline HTML runner containing the module.

Program control flow and scalar computation run in Wasm. The [JavaScript host](../runtime/wasm.js) supplies reference handles, strings, collections, console output and selected drawing and audio operations. The binary requires these imports. Use the existing `brz web` exporter for browser networking, async or physics helpers. Native C imports are unavailable in browser exports.

## Unity 6

```sh
./brz unity examples/Spinner.brz -o build/Spinner.cs
./brz unity examples/Slipstream.brz -o build/Slipstream.cs
```

Copy **build/Spinner.cs** into a Unity project's Assets folder. Add a cube to a scene with a camera, attach Spinner to the cube, and press Play. The cube spins at 90 degrees per second. Hold W to move along its local forward axis. Change **B Speed** in the Inspector to tune it. Unity saves serialized fields on existing components, so reset the component to pick up changed defaults.

For the arcade game, attach **build/Slipstream.cs** to an empty GameObject instead. Use the Game view. The component renders with Unity's immediate-mode GUI. Rebuild into Assets after edits, e.g. `./brz unity examples/Spinner.brz -o ../MyGame/Assets/Spinner.cs`. The filename must start with an uppercase letter and match the generated component name.

### Automatic import in Unity 6

1. Keep the Breeze compiler folder outside Assets. Copy only [BreezeImporter.cs](../unity/Editor/BreezeImporter.cs) to **Assets/Editor/** and let Unity finish compiling.
2. Choose **Tools → Breeze → Select compiler** and select the file named `brz`. The importer remembers this path and reimports existing Breeze files. It also checks the BRZ_PATH environment variable and the default ~/Documents/Codex/Breeze/brz location. The editor invokes the native compiler directly.
3. Copy **examples/Pulse.brz** into Assets. After import, attach **Pulse.cs** to an empty GameObject. Press Play and focus the Game view. Saving edits regenerates the adjacent script and requests an asset import when its content changes.

Use unique PascalCase filenames across your project. The importer capitalizes the first letter and replaces punctuation with underscores. A generated file has a source GUID comment. Keep edits in the .brz file. The importer preserves files without the matching marker, including manual CLI exports. Choose either manual export or automatic import for a given destination. Syntax errors appear in the Unity Console with the line number and leave the last successful script in place. After renaming, moving or deleting a .brz file, check for leftover generated scripts and remove obsolete ones manually. Only import trusted projects and select a trusted compiler.

[Back to Breeze](../README.md)
