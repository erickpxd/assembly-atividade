# Task 6.4 — Numerical Processing with WebAssembly

The browser reads and validates a list of signed 32-bit integers. The compiled
C++ module returns the average, maximum, minimum, and count strictly above a
threshold. The sample `4, 10, 7, 20, 3, 15` with threshold `8` produces
`9.83`, `20`, `3`, and `3`, respectively.

## Run locally

From this folder, serve the included build over HTTP:

```sh
python3 -m http.server 8000
```

Open `http://localhost:8000/` in a current browser and select **Calculate**.
The application accepts up to 100,000 comma-separated integers and rejects
empty entries, decimal values, and integers outside the signed 32-bit range.

## Rebuild

Activate an Emscripten SDK in your shell, then run:

```sh
emcc -v
bash build.sh
```

The checked build used Emscripten 4.0.10. `metrics.js` and `metrics.wasm` are
generated together. `app.js` copies the input into the 32-bit heap view and
releases the allocation once the compiled functions have returned.
`evidence/` contains captures of the C++ source, compilation, and browser run.

Reference: [Emscripten interoperability guide](https://emscripten.org/docs/porting/connecting_cpp_and_javascript/Interacting-with-code.html).
