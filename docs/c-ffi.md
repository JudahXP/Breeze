# Calling C from Breeze

Run `./brz run examples/CInteropDemo.brz` to try [the native demo](../examples/CInteropDemo.brz). The standard math and string functions below print 12 and 6. Choose a native target for C calls. The Unity, HTML and Wasm exporters cannot resolve external C symbols.

```brz
extern "C" fn sqrt(x: double) -> double
extern "C" fn strlen(value: c_str) -> long

on start:
    print sqrt(144)
    print strlen("Breeze")
```

Declare the exact ABI of a trusted C symbol. Add a top-level `@link("sqlite3")` for a library on the linker's search path. The compiler emits LLVM declarations and calls directly. Use `c_int` for C's 32-bit int and `long` for a 64-bit integer. A C long on Windows is 32 bits. Use `c_str` for a borrowed NUL-terminated input or a returned string copied into Breeze. Never retain an input pointer after the call. Incorrect signatures can crash the program. The initial interface supports scalars, strings and void returns. General pointers, variadic calls and C structures passed by value are outside this release.

## Linking a library

```brz
@link("sqlite3")
extern "C" fn sqlite3_libversion() -> c_str

on start:
    print sqlite3_libversion()
```

Install the SQLite development library for your target before linking. Ensure any shared library can also be found when the executable runs. Use a small C wrapper for APIs that require structures, callbacks or ownership transfers.

[Back to Breeze](../README.md)
