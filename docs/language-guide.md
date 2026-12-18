# Language guide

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

- Use four spaces per level. Start comments with #. Use literals or constructor calls for global variables. Locals can use expressions. Types include int, long, byte, char, float, double, number (double precision), text (double quotes) and bool (true or false). Omit the annotation on let to infer it.
- Write `set points to 0` or `points = 0`. Use += and -= for numbers. Arithmetic supports + - * / % and parentheses. Compare with == != < <= > >= and combine conditions with and, or, not.
- Use `loop 5 times:` or `repeat 5 times:`. The count is rounded down once. Functions take typed arguments. End a typed function with a single outermost return. Omit the arrow for procedures.
- Console scripts use on start. Games also support on update with delta in seconds and on draw. Draw only in on draw and keep state changes in update because Unity can repaint several times per frame.
- Common calls include str(value), abs(x), floor(x), sin(radians), random(low, high). Print goes to the host console.
- Games use held("left"), held("space") or lowercase letter keys. Use clear(color), box(x, y, width, height, color), label(text, x, y, size, color). Coordinates start at the upper left of a 960 × 540 canvas. Use quoted hex colors.
- Unity adds move(x, y, z) in local units and rotate(x, y, z) in degrees. Multiply rates by delta for steady motion.

## Types and functions

### Scalars, tuples and constants

| Breeze type | Native representation |
|---|---|
| `int`, `long` | Signed 64-bit integer |
| `byte`, `char` | Unsigned 8-bit value. Use `'A'` for one byte. |
| `float`, `double` | IEEE 754 binary32 and binary64 |
| `bool` | LLVM i1 |
| `number` | The existing general-purpose double-precision numeric type |

Explicit scalar locals, globals and ordinary function parameters and returns use LLVM values. Containers, optional values, closures, event callbacks and the dynamic runtime still use boxed values where needed. Use `byte_at(source, i)` for byte-oriented native scanning. It returns zero outside the string. Narrowing conversions can lose precision. The JavaScript and Unity exporters use their existing numeric mappings, so large integers and overflow can differ across targets.

```brz
const LIMIT: int = 12

fn bounds() -> (int, string):
    return (LIMIT, "items")

on start:
    let (count, name) = bounds()
    print str(count) + " " + name
```

A constant prevents rebinding. It does not freeze a referenced list or class. Use flat tuples for multiple returns. Match the number of bindings to the tuple's arity.

### Value types, generics and callbacks

```brz
import "std/collections"

struct Point:
    x: int
    y: int

on start:
    let a = Point()
    a.x = 7
    let b = a
    b.x = 12
    print a.x
    let scale: int = 2
    let twice = (n: int) => n * scale
    let values: list<int> = [1, 2, 3]
    let selected = values.map(twice).filter((n: int) => n > 2)
    print first<int>(selected)
```

Struct locals use stack storage on native targets. Copies are shallow, so reference-valued fields can still share data. Classes retain reference semantics. Declare generic types with `struct Stack<T>:` or `class Box<T>:` and generic functions with `fn first<T>(items: list<T>) -> T?:`. The compiler specializes one simple type parameter at a time. Explicitly supply the type for complex call sites. See [Stack and Player](../examples/AsyncDemo.brz) and [first and last](../std/collections.brz).

Single-argument expression lambdas can be stored, passed as `fn<int,int>` and used with list `.map` and `.filter`. Native closures capture local values when created. A filter predicate must return bool.

### Objects and interfaces

```brz
interface Scored:
    fn score() -> int

class Entity:
    protected points: int = 10
    fn score() -> int:
        return self.points

class Player extends Entity implements Scored:
    static let bonus: int = 4
    override fn score() -> int:
        return super.score() + Player.bonus

on start:
    let player: Scored = Player()
    print player.score()
```

A class can extend one base and implement one interface. Use matching method signatures. Members are public by default. Private members belong to their declaring class, and protected members are available to subclasses. Use `static let` and `static fn` for type-level members. Dispatch through base and interface values selects the implementation at runtime.

### Async work, waits and timers

```brz
import "std/net"

async fn fetch_profile():
    let reply = await http_get("http://127.0.0.1:8000/")
    print reply.status

on start:
    spawn fetch_profile()
    wait 50 ms
    print "Request started"

every 2 seconds:
    print "Tick"
    stop_timers()
```

- Declare a top-level `async fn`. Use `spawn` for an independent invocation or `await` for its result. Events can also use `wait` and `await`. Supported units include `ms`, `seconds` and `minutes`.
- `every` takes a positive literal interval. It first runs after that interval. `stop_timers()` ends all repeating timers. A console program stays alive while tasks or timers remain.
- Native workers share a serialized Breeze heap. Timed waits, file reads and HTTP transfers release the execution lock. A CPU-heavy loop can still hold up other tasks. Yield with a wait or split work across updates. Keep window drawing on the main thread. Suspended tasks keep their arguments and tracked frames alive across collection.
- Use `await read_file_async(path)`, `await http_get(url)` or `await http_post(url, data, type)` inside an event or async function. The HTML exporter uses promises and fetch, and Unity uses Tasks. Browser file paths resolve as URLs. The direct Wasm target currently excludes async tasks.

## Data and control flow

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

### Tagged enums and recursive data

```brz
enum Expr:
    Number(value: number)
    Binary(left: Expr, op: string, right: Expr)

fn evaluate(term: Expr) -> number:
    let total = 0
    match term:
        case Expr.Number(value):
            total = value
        case Expr.Binary(left, symbol, right):
            if symbol == "+":
                total = evaluate(left) + evaluate(right)
    return total

on start:
    let tree = Expr.Binary(Expr.Number(10), "+", Expr.Number(32))
    print evaluate(tree)
```

Use one variant per line. Bind the payload fields in order and cover all variants or finish with `case _:`. Class fields can hold recursive links such as `next: Node? = none` and `children: list<Node>`. See [the recursive enum test](../tests/recursive.brz) and [the standalone test](../tests/test04.py).

### Handling errors

```brz
on start:
    try:
        let source = read_file("settings.txt")
        if source.length == 0:
            throw "Empty settings"
        print source
    catch message:
        print "Could not load settings: " + message
```

`throw` and `fail(message)` raise text errors. Calls propagate errors to the nearest enclosing catch. Native file I/O failures are catchable. A nonzero shell exit remains a numeric result. Use `exit(1)` to fail a CLI test. Compiler errors normally include the file and line. The checker stops at the first error. Use trusted source files only. Scripts can write files and execute shell commands. `embed("relative/path")` reads a text resource during compilation and includes it as a literal.

## Projects and standard library

### Projects and imports

Put a file named `breeze.toml` in your project directory and run `brz build` or `brz run` there. The manifest accepts these quoted string keys, optionally under [project]. Only entry is required. Targets are native, console, web and unity. Without a target both commands use native code. The legacy console target exports JavaScript with build and uses native execution with run. A web manifest opens the exported file with run. Supplying a source file bypasses the manifest.

```toml
name = "Arena"
version = "0.8.0"
entry = "Game.brz"
target = "web"
```

Use `import "Entities.brz"` at the top level. Paths are relative to the importing file. Each source loads once into one namespace. Cycles report the import chain. Keep names unique. In Unity keep imported modules under Assets so the importer can track dependencies. Modules containing only declarations do not need separate components.

### Bundled standard library

The compiler embeds these [Breeze modules](../std/). Import them without the file extension.

| Import | Functions |
|---|---|
| `std/memory` | Native [collection controls and cell counters](performance.md#native-garbage-collection) |
| `std/animation` | `tween(start, finish, time, duration)` with smooth easing |
| `std/color` | `rgb(red, green, blue)` returns a hex string for channels 0–255 |
| `std/physics` | `overlaps(x, y, w, h, other_x, other_y, other_w, other_h)` tests rectangles |
| `std/input` | `key_axis("a", "d")` returns −1, 0 or 1 |
| `std/os` | Native `os_name()` and `architecture()` |
| `std/process` | `run_checked(command)` throws for nonzero exit status. Only pass trusted commands |
| `std/http` | Re-exports `std/net` and adds `http_ok(response)` and `post_json(url, payload)` |
| `std/math` | `smoothstep(lo, hi, x)`, `clamp(value, lo, hi)`, `lerp(a, b, t)` |
| `std/time` | `Stopwatch()` with `.reset()` and `.milliseconds()`, plus `elapsed(started)` since an earlier `seconds()` reading |
| `std/random` | `RandomStream(seed).next_int()` for seeds 1–2147483646, plus `random_int(lo, exclusive)` for a nonempty integer range |
| `std/json` | Structured parsing, typed getters and serialization |
| `std/net` | HTTP responses, raw sockets and WebSocket clients |

Additional bundled modules include `std/fs` (read_or), `std/path` (path_join and basename), `std/string` (blank and repeat_text), `std/collections` (first, last and `filled<T>(size, initial)`), `std/async` (delay), `std/log` (info and warning) and `std/testing` (expect).

### Text and system calls

Strings support `.length`, `.split(separator)`, `.trim()`, `.starts_with(prefix)`, `.ends_with(suffix)`, `.contains(part)`, `.replace(old, new)`, `.slice(start, end)` and `.char_at(index)`. Slice uses a nonnegative start and exclusive end within bounds. For portable indexing use ASCII. JavaScript and C# count UTF-16 units, while native Breeze counts UTF-8 bytes. `is_alpha(ch)` and `is_digit(ch)` test ASCII characters.

| Call | Result |
|---|---|
| `args()` | List of process arguments after the executable |
| `read_file(path)` | UTF-8 text |
| `write_file(path, content)` | Creates or replaces the file |
| `file_exists(path)` | Whether a regular file exists |
| `run_command(cmd)` | Waits for a shell command and returns its exit status |

These calls are for Node, native and supported Unity desktop hosts. Browser exports reject them. Paths resolve from the process working directory. Only run trusted scripts. Commands execute with the current user's permissions. Never insert untrusted input into shell commands.

### Audio

```brz
let chime: Sound = load_sound("assets/hit.wav")
on start:
    play_music("assets/loop.ogg", true, 0.4)

on update:
    if held("space"):
        music_volume(0.2)
    else:
        music_volume(0.4)
```

Call `play_sound(chime, 0.8)` once per trigger. Playback overlaps. `play_music(path, loop, volume)` replaces the current music track. `stop_music()` stops it. Volumes are clamped to 0–1. Literal paths are relative to the source and embedded in the export. Dynamic paths use the target's filesystem or browser URL rules.

Native builds use SDL2_mixer with WAV, MP3 and OGG Vorbis support. They cache up to 256 clips and use 48 effect channels. Browser builds decode with Web Audio and may need a tap or keypress to resume playback. Unity uses AudioSource and UnityWebRequestMultimedia, loading embedded files via temporary local storage. Browser and Unity codec support varies by device.

### JSON and high scores

```brz
import "std/json"

on start:
    let record = json_parse("{\"best\":12,\"bonus\":true}")
    let fields = get_map(record)
    print get_number(fields["best"])
    fields["best"] = JsonValue("number","24")
    save_data("score.json",json_stringify(record))
```

`json_parse` returns a recursive `JsonValue`. Its `kind` is `string`, `number`, `bool`, `list`, `map` or `null`. Use `get_string`, `get_number`, `get_bool`, `get_list` and `get_map` on a value. Invalid syntax and mismatched getters throw. Parsing retains numeric spellings, supports escaped strings and limits nesting to 128 levels. Native text cannot contain NUL. When constructing a value manually, supply a valid JSON spelling for numbers, booleans and null. Populate `.items` or `.fields` for collections.

`save_data(key, text)` and `load_data(key)` use files relative to the working directory on native targets, localStorage in browsers and PlayerPrefs in Unity. Missing keys read as empty text. Use an application-controlled filename on native targets.

### HTTP and multiplayer

```brz
import "std/net"

on start:
    let reply = http_get("http://127.0.0.1:8000/")
    if reply.done:
        print reply.status
        print reply.body
```

`http_get(url)` and `http_post(url, body, content_type)` return an `HttpResponse` with `status`, `body`, `error` and `done`. Native HTTP uses libcurl synchronously, with a 15-second timeout and 16 MiB body limit. Keep requests out of the frame loop. Browser fetch and UnityWebRequest complete asynchronously. Store their response globally and check `.done` in `on update`. Browsers enforce CORS.

| Transport | API and behavior |
|---|---|
| UDP | `udp_bind(port)`, `udp_send(id, host, port, text)`, `udp_recv(id)`. Use port 0 to allocate an available port. |
| TCP | `tcp_listen(port)`, `tcp_accept(listener)`, `tcp_connect(host, port)`, `tcp_send(id, text)`, `tcp_recv(id)`. Accept returns 0 while waiting. TCP is a byte stream. Frame messages and handle partial writes. |
| WebSocket | `ws_connect(url)`, `ws_send(id, text)`, `ws_recv(id)`. Native ws/wss connection setup can block for up to 10 seconds. Subsequent reads and writes poll the socket. Browser and Unity connections open asynchronously. |
| Shared | `socket_ready(id)` checks connection readiness. `socket_port(id)` reports a raw socket's local port. `socket_close(id)` releases a handle. |

Raw sockets use IPv4 addresses or `localhost`. Listeners bind all local interfaces. Use a trusted network. Poll once per frame. A receive returns empty text when nothing is ready, and sends report accepted byte counts. Use short UTF-8 messages without NUL. UDP is unreliable. Native uses BSD sockets or Winsock2. Unity maps raw traffic to UdpClient and Socket and WebSockets to ClientWebSocket. HTML exports support HTTP and WebSocket clients. Raw TCP and UDP produce a browser compile error.

Run [NetChat](../examples/NetChat.brz) with `./brz run examples/NetChat.brz` to ping yourself. For two local windows, build once and run the following commands in separate terminals. Type letters, numbers and spaces, then press Return.

```sh
./brz build examples/NetChat.brz
./build/NetChat 4100 4101
./build/NetChat 4101 4100
```

## Objects and games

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

### Drawing with sprites and 3D

```brz
let angle = 0
on update:
    angle += delta * 60

on draw:
    clear("#171329")
    set_camera_3d(vec3(0,3,6), vec3(0,0,0), 55)
    set_light_dir(vec3(-1,2,1))
    draw_plane(vec3(0,-1,0), vec2(9,9), "#584a82")
    draw_cube(vec3(0,0,0), vec3(2,2,2), vec3(0,angle,0), "#66ffdb")
    draw_text("Breeze", 30, 24, 28, "#ffffff")
```

Draw a background first, then a single depth-tested 3D pass, then any sprites and text. Use `#RRGGBB` colors. World coordinates are right-handed with +Y up. Rotations are degrees around X, Y and Z in that order. The 960 × 540 overlay starts at the top left with +Y down.

| Call | Behavior |
|---|---|
| `set_camera_3d(eye, target, fov)` | Two vec3 positions and a vertical field of view in degrees between 0 and 180. Use distinct positions. |
| `set_light_dir(direction)` | A nonzero vec3 pointing toward the directional light. |
| `draw_cube(pos, size, rotation, color)` | Center, full dimensions and Euler rotation are vec3 values. |
| `draw_plane(pos, size, color)` | Center on the XZ plane at pos.y with vec2 width and depth. |
| `draw_sphere(pos, radius, color)` | A vec3 center and numeric radius. |
| `draw_mesh(vertices, pos, size, rotation, color)` | Each three entries of a list of vec3 form a triangle. Use counterclockwise winding viewed from the front. Size scales local vertices. |
| `load_texture("assets/runner.png")` | Returns a text handle. Literal PNG paths are relative to the importing source and embedded at compile time. Dynamic paths depend on the target's filesystem or URL rules. |
| `draw_sprite(tex, x, y, w, h, rotation)` | Size in overlay pixels and clockwise rotation about the center. |
| `draw_text(text, x, y, size, color)` | Draw top-aligned text. For SDL games set BRZ_FONT to a TTF file to override the system default. |
| `seconds()` | Monotonic time in seconds. Use differences for elapsed time. |

Native games using these calls use SDL2, SDL2_image, SDL2_ttf and OpenGL 2.1. HTML combines WebGL with Canvas 2D. Unity 6 uses a camera, directional light, pooled GameObjects with MeshRenderers and a GUI overlay. Attach the exported component to an empty GameObject in a clean scene using the built-in renderer or URP. Include the appropriate Standard or URP Lit shader in player builds. Generated visuals do not automatically add physics colliders.

## How it works

1. [Import and lexing](../compiler/lexer.brz) load each file once and retain file and line positions. [Declaration scanning](../compiler/typechecker.brz) records function signatures, types, fields, events and payloads before checking bodies.
2. [Expression parsing](../compiler/parser.brz) constructs typed expression nodes and lowers them as it parses. [Statement generation](../compiler/statements.brz) handles control flow, matching and recovery. The compiler uses a single pass over bodies with immediate lowering instead of retaining a full syntax tree.
3. [LLVM emission](../compiler/codegen_llvm.brz) produces direct function calls, numeric instructions, branches and runtime calls. Clang optimizes and links the resulting .ll with the embedded [C runtime](../runtime/breeze_rt.c) and the selected [SDL/OpenGL](../runtime/graphics.h) or [Cocoa](../runtime/window.m) bindings. The compiler writes these resources into a private temporary directory for linking. The [operation list](../runtime/ops.def) defines the ABI shared by the runtime and compiler.
4. The native runtime recycles cells at allocation-sensitive loop boundaries, game frames and editor requests. It traces live references, including cyclic graphs. Maps use a hash index from 12 entries. See [performance and memory](performance.md) for the storage model and tuning guidance. Native string lengths and indexing count UTF-8 bytes.
5. [Web](../compiler/codegen_web.brz) and [Unity](../compiler/codegen_unity.brz) use the same front end with embedded export templates. The [language server](../compiler/lsp.brz) uses the same compiler and communicates over stdio.

This preview has regression coverage for the original games and language examples. It does not guarantee every possible 0.3 program. The checker has limited control-flow analysis, including narrowing of optional references. Prefer explicit types for empty collections, distinct local names and simple matches. Some malformed input can still reach the target compiler.

[Back to Breeze](../README.md)
