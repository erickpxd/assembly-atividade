import createMetrics from "./metrics.js";

const form = document.querySelector("#metrics-form");
const status = document.querySelector("#status");
const results = document.querySelector("#results");
const calculate = document.querySelector("#calculate");
const numbers = document.querySelector("#numbers");
const thresholdInput = document.querySelector("#threshold");

function parseInt32(text) {
  const value = Number(text);
  if (!/^[+-]?\d+$/.test(text) || value < -2147483648 || value > 2147483647) {
    throw new Error("Use signed 32-bit integers for measurements and the threshold.");
  }
  return value;
}

function measure(module, values, threshold) {
  const pointer = module._malloc(values.length * Int32Array.BYTES_PER_ELEMENT);
  if (!pointer) {
    throw new Error("The WebAssembly module could not allocate memory.");
  }
  try {
    // Convert the byte address to an index in the 32-bit heap view.
    module.HEAP32.set(values, pointer / Int32Array.BYTES_PER_ELEMENT);
    const length = values.length;
    return {
      average: module._average(pointer, length).toFixed(2),
      maximum: module._max_value(pointer, length),
      minimum: module._min_value(pointer, length),
      range: module._value_range(pointer, length),
      count: module._count_greater_than(pointer, length, threshold),
    };
  } finally {
    module._free(pointer);
  }
}

try {
  const module = await createMetrics();
  status.textContent = "WebAssembly loaded.";
  calculate.disabled = false;

  form.addEventListener("submit", (event) => {
    event.preventDefault();
    results.hidden = true;
    try {
      const entries = numbers.value.split(",");
      if (entries.length > 100_000) {
        throw new Error("Enter at most 100,000 measurements.");
      }
      const values = entries.map((entry) => parseInt32(entry.trim()));
      const threshold = parseInt32(thresholdInput.value);
      const metrics = measure(module, values, threshold);

      for (const [id, value] of Object.entries(metrics)) {
        document.getElementById(id).textContent = value;
      }
      document.querySelector("#count-label").textContent = `Above ${threshold}`;
      status.classList.remove("error");
      status.textContent = `WebAssembly processed ${values.length.toLocaleString("en-US")} measurements.`;
      results.hidden = false;
    } catch (error) {
      status.classList.add("error");
      status.textContent = error.message;
    }
  });
} catch (error) {
  status.classList.add("error");
  status.textContent = "Could not load WebAssembly. Serve this folder over HTTP and check the build.";
  console.error(error);
}
