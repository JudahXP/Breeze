# Breeze 0.3 · .brz

Breeze compiles readable, event-driven scripts into native executables via Rust, JavaScript for Node and browsers, or C# components for Unity. Its syntax draws on [Skript's event and function structures](https://docs.skriptlang.org/structures.html) and C# and C++ typed functions and operators. It has its own grammar and does not load Minecraft plugins or existing .sk files.

## Try it

**[Arena](build/Arena.html)** is the new 0.3 demo. Download the HTML file and open it locally. Press Space to start, then steer with A/D, the arrow keys or either side of the touchscreen. Catch gold squares before you lose three lives. The [project](examples/Arena/) combines two modules, classes, events, lists, a score map, vectors and an enum state machine.

Open **[Pulse](build/Pulse.html)** and press Space or tap to jump. Jump again as each red barrier approaches. After a crash, tap once to reset and again to launch. The [game source](examples/Pulse.brz) uses classes, custom events and physics. The browser games run offline.

Open **build/Slipstream.html** directly in a browser. Press Space to launch, then use A/D or the arrow keys to steer. On touchscreens, hold either half of the game. Each gate adds a point. Press Space again after a crash.

To build from source, use Python 3.9+ and Node.js 18+ for the console. No third-party Python packages are needed. Run from this folder.

```sh
./brz run examples/hello.brz
./brz run examples/arena.brz
./brz web examples/Pulse.brz -o build/Pulse.html
./brz unity examples/Pulse.brz -o build/Pulse.cs
./brz web examples/Slipstream.brz -o build/Slipstream.html
./brz unity examples/Spinner.brz -o build/Spinner.cs
./brz unity examples/Slipstream.brz -o build/Slipstream.cs
```

On Windows use `py -3 brz` instead of `./brz`. Build commands replace the destination file. Keep edits in the .brz source.

## Breeze 0.3 guide

### Build and run

Python 3.9+ drives the compiler. Node 18+ is used by the console runner. For native builds install Rust with `brew install rust` or [rustup](https://rustup.rs). Only rustc and a working system linker are required for native compilation. rustfmt is optional. Once installed, compilation needs no network, Cargo packages or third-party Python libraries. The executable runs without Python, Rust or Node on a compatible machine.

```sh
./brz --version
./brz build examples/MiniTokenizer.brz --native
./build/MiniTokenizer examples/hello.brz
./brz run examples/MiniTokenizer.brz --native -- examples/Pulse.brz --count
./brz run examples/MiniTokenizer.brz -- examples/Pulse.brz --count
./brz unity examples/Arena/Game.brz -o build/Arena.cs
(cd examples/Arena && ../../brz build)
```

- `run file.brz` keeps the 0.1 Node console behavior. Arguments after `--` go to the program.
- `build file.brz --native` writes optimized Rust and the executable in build/. Native programs enter at `on start:`. Use loops for simulations. Native windowing and the game event loop are outside this release. Use web or Unity for graphics and input.
- `web` and `unity` still export directly. With a manifest, `run` launches console/native programs or opens the browser export. Unity projects generate C# to attach in the editor.
- [MiniTokenizer](examples/MiniTokenizer.brz) recognizes identifiers, integers, strings, comments and symbols. This is a lexer written in Breeze. The compiler itself is still Python.

### Projects and imports

Put a file named `breeze.toml` in your project directory and run `brz build` or `brz run` there. The manifest accepts these quoted string keys, optionally under [project]. Only entry is required. Targets are native, console, web and unity. Without target, build defaults to native and run to console. Supplying a source file bypasses the manifest.

```toml
name = "Arena"
version = "0.3.0"
entry = "Game.brz"
target = "web"
```

Use `import "Entities.brz"` at the top level. Paths are relative to the importing file. Each source loads once into one namespace. Cycles report the import chain. Keep names unique. In Unity keep imported modules under Assets so the importer can track dependencies. Modules containing only declarations do not need separate components.

### Collections, loops and vectors

```brz
on start:
    let items = [1, 2, 3]
    add 4 to items
    remove 2 from items
    items.push(8)
    items[0] = items.pop()
    let stats: map<string, number> = {"hp": 100}
    stats["hp"] -= 5
    for key in stats.keys():
        print key + " = " + str(stats[key])
    let location = vec3(3, 4, 0)
    print location.length()
    print location.normalized().x
```

Lists and maps share mutations across references. Use `let enemies: list<Enemy> = []` and `let scores: map<string, number> = {}` for empty collections. List indices are zero-based. Use valid integer indices, check `.length` before popping, and use `.has(key)` before looking up missing keys. List removal deletes the first matching value. Map `.remove(key)` deletes the entry. Map key types include text, number, bool and enums. Key iteration order can vary by target.

`for item in items:` iterates a snapshot. Treat the loop variable as read-only. `while condition:` tests before each pass. Vectors have x/y or x/y/z components, component-wise arithmetic, scalar multiplication and division, length(), distance(other) and normalized(). Assign a new vector to replace a field. Unity vectors use single precision.

### Enums and nullable values

```brz
enum Mode:
    Playing
    Paused

on start:
    let mode = Mode.Playing
    let nickname: string? = none
    match mode:
        case Mode.Playing:
            nickname = "Pilot"
        case Mode.Paused:
            print "Paused"
    if nickname != none:
        print nickname.trim()
```

Use plain enum variants with no payload. Cover every variant or finish with `case _:`. A type ending in ? accepts none. Check a named optional with `if value != none:` before using it as the underlying type. An `else` after `if value == none:` also narrows it. Keep the reference stable inside the checked block.

### Text and system calls

Strings support `.length`, `.split(separator)`, `.trim()`, `.starts_with(prefix)`, `.ends_with(suffix)`, `.contains(part)`, `.replace(old, new)`, `.slice(start, end)` and `.char_at(index)`. Slice uses a nonnegative start and exclusive end within bounds. For portable indexing use ASCII. JavaScript and C# count UTF-16 units, while native Rust counts Unicode scalar values. `is_alpha(ch)` and `is_digit(ch)` test ASCII characters.

| Call | Result |
|---|---|
| `args()` | List of process arguments after the executable |
| `read_file(path)` | UTF-8 text |
| `write_file(path, content)` | Creates or replaces the file |
| `file_exists(path)` | Whether a regular file exists |
| `run_command(cmd)` | Waits for a shell command and returns its exit status |

These calls are for Node, native and supported Unity desktop hosts. Browser exports reject them. Paths resolve from the process working directory. Only run trusted scripts. Commands execute with the current user's permissions. Never insert untrusted input into shell commands.

## Unity

Copy **build/Spinner.cs** into a Unity project's Assets folder. Add a cube to a scene with a camera, attach Spinner to the cube, and press Play. The cube spins at 90 degrees per second. Hold W to move along its local forward axis. Change **B Speed** in the Inspector to tune it. Unity saves serialized fields on existing components, so reset the component to pick up changed defaults.

For the arcade game, attach **build/Slipstream.cs** to an empty GameObject instead. Use the Game view. The component renders with Unity's immediate-mode GUI. Rebuild into Assets after edits, e.g. `./brz unity examples/Spinner.brz -o ../MyGame/Assets/Spinner.cs`. The filename must start with an uppercase letter and match the generated component name.

## Language guide

```brz
let points: number = 0

function reward(level: number) -> number:
    return level * 10

on start:
    repeat 3 times:
        add reward(2) to points
    if points >= 50:
        print "Bonus! " + str(points)
    else:
        print "Keep going"
```

- Use four spaces per level. Start comments with #. Use literals or constructor calls for global variables. Locals can use expressions. Types are number (double precision), text (double quotes) and bool (true or false). Omit the annotation on let to infer it.
- Write `set points to 0` or `points = 0`. Use += and -= for numbers. Arithmetic supports + - * / % and parentheses. Compare with == != < <= > >= and combine conditions with and, or, not.
- Use `loop 5 times:` or `repeat 5 times:`. The count is rounded down once. Functions take typed arguments. End a typed function with a single outermost return. Omit the arrow for procedures.
- Console scripts use on start. Games also support on update with delta in seconds and on draw. Draw only in on draw and keep state changes in update because Unity can repaint several times per frame.
- Common calls include str(value), abs(x), floor(x), sin(radians), random(low, high). Print goes to the host console.
- Games use held("left"), held("space") or lowercase letter keys. Use clear(color), box(x, y, width, height, color), label(text, x, y, size, color). Coordinates start at the upper left of a 960 × 540 canvas. Use quoted hex colors.
- Unity adds move(x, y, z) in local units and rotate(x, y, z) in degrees. Multiply rates by delta for steady motion.

## What's new in 0.2

### Classes and events

Run `./brz run examples/arena.brz` for a complete console example. This smaller example prints `40`.

```brz
class Enemy:
    health: number
    let name: string = "Slime"

    init(hp: number):
        self.health = hp

    fn damage(amount: number):
        self.health -= amount
        trigger hit(self.health)

on hit(remaining: number):
    print remaining

on start:
    let enemy: Enemy = Enemy(50)
    enemy.damage(10)
```

- Declare fields with or without `let`. Fields use primitive types. Defaults are 0, false and empty text. `string` aliases `text`. Omit `init` for a zero-argument constructor. Each call creates an independent object. Use `self` or `this` inside methods.
- Object variables hold references. Pass objects to functions and events, return them from methods, or assign fields with `set enemy.health to 50`. `fn` and `function` are interchangeable. Use `-> void` or omit the result type for procedures.
- `trigger reset` runs every `on reset:` listener synchronously in source order. Parameter types must agree across listeners. Keep event chains finite. Events belong to one script instance. The runtime fires start, update, draw and collide.
- Code generation uses JavaScript classes and nested C# classes. Global objects initialize in declaration order before start (in Awake on Unity). Avoid accessing later objects from constructors.

### Physics

This example makes a square fall onto a platform and jump. Use the web or Unity target.

```brz
on start:
    body(480, 200, 40, 40)
    platform("floor", 480, 20, 960, 40)
    set_gravity(900)

on update:
    if held("space") and is_grounded():
        apply_force(0, 400, 0)

on collide(other):
    print other

on draw:
    clear("#13152b")
    box(0, 500, 960, 40, "#624db8")
    box(body_x() - 20, 540 - body_y() - 20, 40, 40, "#74f1cf")
```

| Helper | Behavior |
|---|---|
| `body(x,y,w,h)` | Set the player's center and positive dimensions. Call once in start. |
| `platform(name,x,y,w,h)` | Add a fixed rectangle using its center. Start the body outside platforms. |
| `body_x()`, `body_y()` | World position, measured right and up. Draw at screen Y = 540 − world Y. |
| `set_velocity(x,y,z)` | Replace velocity in units per second. |
| `apply_force(x,y,z)` | Apply an instant change in velocity independent of mass. |
| `set_gravity(g)` | Set downward acceleration on this body. Use 0 to disable it. |
| `is_grounded()` | Check for support underneath the player. |
| `on collide:` or `on collide(other):` | Run on contact entry. The optional argument is the platform or GameObject name. |

The browser simulates one moving axis-aligned rectangle against static rectangles in XY. Z does not affect drawing or collisions. Unity uses a 3D Rigidbody and BoxCollider for `body`, locks Z and rotation, and creates static colliders for platforms. For Pulse use **one empty GameObject at unit scale** and attach Pulse.cs. The demo draws in the Game view. For a separate 3D game, omit `body` and use a dynamic Rigidbody and collider on your own object. A CharacterController supports the ground query only. Avoid combining it with a dynamic Rigidbody. Physics timing, fonts, random sequences and numeric formatting can differ by target.

### Automatic import in Unity 6

1. Keep the Breeze compiler folder outside Assets. Copy only [BreezeImporter.cs](unity/Editor/BreezeImporter.cs) to **Assets/Editor/** and let Unity finish compiling.
2. Choose **Tools → Breeze → Select compiler** and select the file named `brz`. The importer remembers this path and reimports existing Breeze files. It also checks the BRZ_PATH environment variable and the default ~/Documents/Codex/Breeze/brz location. Set BRZ_PYTHON to an absolute Python 3.9+ executable path before starting Unity if needed.
3. Copy **examples/Pulse.brz** into Assets. After import, attach **Pulse.cs** to an empty GameObject. Press Play and focus the Game view. Saving edits regenerates the adjacent script and requests an asset import when its content changes.

Use unique PascalCase filenames across your project. The importer capitalizes the first letter and replaces punctuation with underscores. A generated file has a source GUID comment. Keep edits in the .brz file. The importer preserves files without the matching marker, including manual CLI exports. Choose either manual export or automatic import for a given destination. Syntax errors appear in the Unity Console with the line number and leave the last successful script in place. After renaming, moving or deleting a .brz file, check for leftover generated scripts and remove obsolete ones manually. Only import trusted projects and select a trusted compiler.

### VS Code

Copy [vscode-breeze](vscode-breeze/) into your user extensions directory as a folder, then run **Developer: Reload Window**. On macOS or Linux, from this repository, run

```sh
mkdir -p ~/.vscode/extensions
cp -R vscode-breeze ~/.vscode/extensions/
```

On Windows the destination is `%USERPROFILE%\.vscode\extensions\vscode-breeze`. Open a .brz file, check that the language mode says Breeze, and use **Insert Snippet** for start, update, collide, class or fn. Set **Breeze: Compiler Path** in User Settings to the absolute path of the trusted `brz` script, or put `brz` on PATH. Set **Breeze: Python Path** if python3 is unavailable in the editor. Reload the window after changing these settings.

The extension launches `brz lsp` over stdio without npm dependencies. It sends full text on edits. The server uses the compiler for diagnostics and offers completions, hover and definitions across relative imports. Type a dot after a named string, collection, vector or object to see members. The server reports the first compiler error per project and checks target-independent language rules. Build for your chosen target to check platform availability. Symbol lookup is best for distinct names and simple receivers. Shadowed names and complex chained expressions can give incomplete results.

## Verification

Run from the repository root in this order.

```sh
python3 tests/test.py
python3 tests/test03.py
bash tests/unity.sh
python3 tests/benchmark.py
```

The first suite covers 0.1/0.2 and rebuilds Slipstream and Pulse. The second checks Node and Rust output, imports, diagnostics, editor protocol requests, the tokenizer, and Arena gameplay. The macOS Unity script compiles the C# exports and editor importer with warnings treated as errors. It uses Unity 6000.7.0f1 by default. Set UNITY_SCRIPTING to a different editor's Unity.app/Contents/Resources/Scripting directory if needed. Importer tests use simulated editor callbacks. The benchmark times one warmup and seven measured subprocess runs per target and checks token counts. Native compilation is excluded. Node timings include the Python front end.

The repository contains portable game exports and the tokenizer's generated Rust. Rebuild native executables on your own platform.
