const assert = require("node:assert/strict");
const { execFileSync } = require("node:child_process");
const fs = require("node:fs");
const acorn = require("acorn");

const original = "calculator.js";
const generated = "calculator.transpiled.js";
const source = fs.readFileSync(original, "utf8");
const output = fs.readFileSync(generated, "utf8");
const execute = (file) => execFileSync(process.execPath, [file], { encoding: "utf8" });

assert.throws(() => acorn.parse(source, { ecmaVersion: 5 }), SyntaxError);
acorn.parse(output, { ecmaVersion: 5 });

const expected = "Sum: 15\nDifference: 5\nProduct: 50\nQuotient: 2\n";
assert.equal(execute(original), expected);
assert.equal(execute(generated), expected);

console.log("Both versions produced the expected output.");
console.log("The transpiled file passes the ECMAScript 5 syntax check.");
console.log(`Original: ${Buffer.byteLength(source)} bytes`);
console.log(`Transpiled: ${Buffer.byteLength(output)} bytes`);
