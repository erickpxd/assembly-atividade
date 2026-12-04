# Task 5.4 — Transpiling a JavaScript Calculator

`calculator.js` uses arrow functions, block-scoped declarations, template
literals, default parameters, and array destructuring to report four operations.
Babel reads `babel.config.json` and emits `calculator.transpiled.js`. The preset
targets Internet Explorer 11 and leaves runtime polyfills out of this build.

## Build and verify

Use Node.js and npm. From this folder, run:

```sh
npm ci
npm run build
node calculator.js
node calculator.transpiled.js
npm test
```

Both programs print a sum of 15, a difference of 5, a product of 50, and a
quotient of 2. The test checks those outputs and parses the generated file in
ECMAScript 5 mode. The generated file is included, so the two Node.js commands
can be run immediately. The compatibility check uses an ECMAScript 5 parser.

The Word report includes the analysis, original source, Babel configuration,
and generated code. The `evidence/` folder contains the terminal captures.

Reference: [Babel preset-env](https://babeljs.io/docs/babel-preset-env).
