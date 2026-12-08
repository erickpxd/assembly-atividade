import createFibonacci from "./fibonacci.js";

const SAMPLE_COUNT = 7;
const SUITE = [20, 30, 35, 40];

function fibonacci(n) {
  if (n <= 1) {
    return n;
  }
  return fibonacci(n - 1) + fibonacci(n - 2);
}

function timeCalls(compute, n, calls) {
  let result;
  const start = performance.now();
  for (let i = 0; i < calls; i += 1) {
    result = compute(n);
  }
  return { result, ms: (performance.now() - start) / calls };
}

const median = (values) => [...values].sort((a, b) => a - b)[values.length >> 1];
const yieldToBrowser = () => new Promise((resolve) => setTimeout(resolve, 0));

async function benchmark(wasmFibonacci, n) {
  // Batch short calls to improve timer resolution. Both implementations use the same batch.
  const calls = n <= 20 ? 100 : 1;
  const jsTimes = [];
  const wasmTimes = [];
  let js;
  let wasm;

  for (let sample = 0; sample < SAMPLE_COUNT; sample += 1) {
    await yieldToBrowser();
    if (sample % 2 === 0) {
      js = timeCalls(fibonacci, n, calls);
      wasm = timeCalls(wasmFibonacci, n, calls);
    } else {
      wasm = timeCalls(wasmFibonacci, n, calls);
      js = timeCalls(fibonacci, n, calls);
    }
    if (js.result !== wasm.result) {
      throw new Error(`The implementations disagree for N = ${n}.`);
    }
    jsTimes.push(js.ms);
    wasmTimes.push(wasm.ms);
  }
  return { n, jsResult: js.result, wasmResult: wasm.result,
    jsMs: median(jsTimes), wasmMs: median(wasmTimes) };
}

const form = document.querySelector("#benchmark-form");
const nField = document.querySelector("#n");
const runButton = document.querySelector("#run");
const suiteButton = document.querySelector("#suite");
const status = document.querySelector("#status");
const results = document.querySelector("#results");
const table = document.querySelector("#samples");

function appendResult(result) {
  const row = table.insertRow();
  const values = [
    result.n, result.jsResult, result.wasmResult, result.jsMs.toFixed(3),
    result.wasmMs.toFixed(3), (result.jsMs - result.wasmMs).toFixed(3),
  ];
  for (const value of values) {
    row.insertCell().textContent = value;
  }
}

try {
  const module = await createFibonacci();
  const wasmFibonacci = module._fibonacci;
  runButton.disabled = false;
  suiteButton.disabled = false;
  status.textContent = "WebAssembly loaded.";

  async function runBenchmarks(inputs) {
    runButton.disabled = true;
    suiteButton.disabled = true;
    nField.disabled = true;
    results.hidden = true;
    table.replaceChildren();
    status.classList.remove("error");
    try {
      // Warm both functions outside the timed region.
      for (let i = 0; i < 3; i += 1) {
        fibonacci(25);
        wasmFibonacci(25);
      }
      for (const n of inputs) {
        status.textContent = `Timing both implementations for N = ${n}…`;
        appendResult(await benchmark(wasmFibonacci, n));
        results.hidden = false;
      }
      status.textContent = "Benchmark complete. JavaScript and WebAssembly results match.";
    } catch (error) {
      status.classList.add("error");
      status.textContent = error.message;
    } finally {
      runButton.disabled = false;
      suiteButton.disabled = false;
      nField.disabled = false;
    }
  }

  form.addEventListener("submit", (event) => {
    event.preventDefault();
    const n = nField.valueAsNumber;
    if (Number.isInteger(n) && n >= 0 && n <= 40) {
      runBenchmarks([n]);
    }
  });
  suiteButton.addEventListener("click", () => runBenchmarks(SUITE));
} catch (error) {
  status.classList.add("error");
  status.textContent = "Could not load WebAssembly. Serve the lab over HTTP and check the build.";
  console.error(error);
}
