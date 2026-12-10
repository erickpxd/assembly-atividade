# B.6 Week 6 Lab — WebAssembly

This lab contains a C metrics tutorial and a JavaScript–WebAssembly Fibonacci
benchmark. Both include runnable Emscripten output.

## Run locally

From this folder, run:

```sh
python3 -m http.server 8000
```

- Open `http://localhost:8000/tutorial/` and select **Calculate**. The default
  list and threshold return an average of 9.83, maximum of 20, minimum of 3,
  range of 17, and three values above 8.
- Open `http://localhost:8000/codelab/` and run one Fibonacci input from 0 to
  40, or select **Run four inputs** to measure 20, 30, 35, and 40. The result
  table displays the output of each implementation, median time per call,
  and JavaScript time minus Wasm time.

The benchmark warms both implementations, alternates which one runs first,
and reports the median of seven samples. Each sample batches 100 calls for
inputs up to 20 and uses one call otherwise. The timed region starts after the
module loads and excludes DOM work. Times depend on your machine and browser.

## Rebuild

With the Emscripten SDK active, run:

```sh
emcc -v
bash build.sh
```

The checked build used Emscripten 4.0.10. The build regenerates
`tutorial/metrics.js`, `tutorial/metrics.wasm`, `codelab/fibonacci.js`, and
`codelab/fibonacci.wasm`. See the Word report and `evidence/` for code,
compilation, browser captures, and the recorded benchmark CSV.

Reference: [Emscripten interoperability guide](https://emscripten.org/docs/porting/connecting_cpp_and_javascript/Interacting-with-code.html).
