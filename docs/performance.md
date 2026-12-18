# Native performance and memory

Run [RuntimeDemo](../examples/RuntimeDemo.brz) with `brz run examples/RuntimeDemo.brz`. It updates 1,000 scores using a seeded random stream and prints the elapsed time and collector statistics. For short programs without dependencies, try the [browser playground](https://judahxp.dev/breeze/playground). The playground runs a smaller interpreter. Use the native compiler to measure LLVM code or experiment with the collector.

## Data layout

Use an explicit type for a performance-sensitive buffer.

```brz
import "std/collections"

on start:
    let samples = filled<int>(1024, 0)
    let i: int = 0
    while i < 1024:
        samples[i] = i * i
        i += 1
    print samples[20]
```

- Explicit native numeric list literals and default numeric list fields use contiguous 64-bit slots. Integer slots cover `int`, `long`, `byte` and `char`. Floating slots cover `number`, `float` and `double`. Use `list<int>` or `list<double>` for direct scalar reads. The runtime still supports boxed lists, including inferred lists and results from callbacks. Generic operations can allocate boxes.
- `filled<T>(size, initial)` constructs a resizable list. Reference elements share their initial object. A `for` loop iterates a snapshot even if you append or remove elements in its body.
- A native map keeps entries in insertion order. At 12 keys it adds a hash index. Lookup and insertion are expected constant time for typical keys. Removal moves remaining entries and rebuilds the index in linear time. Hashing a text key takes time proportional to its byte length. Updating an existing key retains its position.
- For small value records, `struct` locals have stack storage with shallow copies. The compiler emits a field offset hint when the layout is known. The runtime verifies the key and falls back to name lookup if needed.
- For ASCII scanners use `byte_at(text, offset)` and slice at token boundaries. The compiler can concatenate a prefix and a local string slice with integer bounds in one allocation. Native offsets count bytes. Splitting a UTF-8 sequence can produce invalid text.

## Native garbage collection

```brz
import "std/memory"

on start:
    set_gc_threshold(4096)
    let i: int = 0
    while i < 50000:
        let _discard = "temporary " + str(i)
        i += 1
    print collection_count()
    print collect()
    print memory_usage()
```

Native code checks the allocation budget at loop boundaries that can allocate. The default floor is 262,144 cell allocations. Set `BRZ_GC_THRESHOLD` to a positive decimal integer before launch or call `set_gc_threshold(cells)`. After a sweep, the next budget is the larger of the floor and the surviving cell count. Lower values can reduce peaks at the cost of more frequent pauses.

The collector traces globals, command arguments, pending errors, native stack records, compiler-tracked temporaries, captured environments and active task arguments. It follows cycles iteratively. Suspended workers keep their registered frames. Slots are reused across loop iterations and can retain a previous value until overwritten or until the function returns.

| Function from `std/memory` | Result |
|---|---|
| `collect()` | Run a synchronous sweep and return the number of reclaimed cells |
| `collection_count()` | Completed sweeps since launch |
| `live_cells()` | Allocated cells, including unreachable cells pending a sweep |
| `peak_cells()` | Highest allocated cell count since launch |
| `memory_usage()` | Allocated cell bytes, excluding external buffers, unused page capacity and native stacks |
| `set_gc_threshold(n)` | Set the allocation floor and next budget |

This is a stop-the-world collector. Large live graphs can still cause frame pauses. No maximum pause or hard memory limit is guaranteed. Cells are reused within arena pages. Pages are returned to the OS at shutdown. A large string or growing list may consume substantial memory without triggering a sweep. Profile process memory separately. Browser and Unity targets use their host runtimes.

## Measuring changes

```sh
./brz bench examples/MiniTokenizer.brz
python3 benchmarks/run.py
python3 benchmarks/run.py --compare
python3 benchmarks/run.py --baseline /path/to/brz-0.7
python3 benchmarks/run.py --lto
```

The [suite](../benchmarks/run.py) checks program results and reports the median of seven subprocess launches after a warmup. Each program is compiled once outside the timed section. The Pulse compilation case times LLVM emission itself. The memory case performs 500,000 iterations and reports peak cells, cells after collection and sweep count. Use a quiet machine and compare multiple runs.

The optional `--compare` mode requires Lua, Mono and mcs on PATH in addition to Python 3. It compares the entire output of [Python](../benchmarks/tokenizer.py), [Lua](../benchmarks/tokenizer.lua) and [C#](../benchmarks/Tokenizer.cs) scanners with [MiniTokenizer](../examples/MiniTokenizer.brz) before timing count mode. The fixture contains 100 copies of Pulse, totaling 270,400 ASCII bytes and 64,900 tokens. Each scanner builds the complete token list. Their algorithms differ and timings include file access, startup and any JIT work. These results apply to this workload only.

To reproduce the 0.7 comparison, extract commit `ce8c54a` in a separate directory using `git archive`, run its platform build script and pass its compiler to `--baseline`. The 0.7 binary embeds its own runtime. Both compilers build the same input files.

## Local results

One run of `benchmarks/run.py --compare --baseline <0.7 compiler>` on macOS 27.2.1 arm64 with Apple Clang 21.0.0 and default `-O3` produced these medians. Each program ran as a new process.

| Workload | 0.7.0 | 0.8.0 |
|---|---:|---:|
| MiniTokenizer | 11.43 ms | 6.63 ms |
| 4,096-key map with 65,536 reads | 463.32 ms | 9.40 ms |
| 200,000 integer appends and reads | 10.62 ms | 4.71 ms |
| One million modular arithmetic steps | 8.38 ms | 7.53 ms |
| One million fixed-point physics updates | 4.58 ms | 5.22 ms |
| 50,000 short-lived particles | 15.99 ms | 14.61 ms |
| Emit Pulse LLVM IR | 12.42 ms | 12.01 ms |

The physics benchmark was slower in this run. A follow-up alternating the two binaries over 31 measured runs gave 3.98 ms for 0.7 and 4.07 ms for 0.8. The small differences in process-level timings are sensitive to machine load.

The memory workload peaked at 4,102 allocated cells, with seven remaining after the final explicit collection. There were 367 sweeps. The other scanners took 50.00 ms (CPython 3.9.6), 48.23 ms (Lua 5.5.1) and 44.18 ms (C# on Mono 6.13). All emitted the same 669,800 output bytes.

[Language guide](language-guide.md) · [CLI reference](cli-reference.md) · [Back to Breeze](../README.md)
