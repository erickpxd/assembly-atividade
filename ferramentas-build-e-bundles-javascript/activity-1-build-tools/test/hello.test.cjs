const assert = require("node:assert/strict");
const test = require("node:test");
const { greeting } = require("../build/hello.js");

test("greeting uses the default name", () => {
  assert.equal(greeting(), "Hello Build Tools");
});

test("greeting uses a supplied name", () => {
  assert.equal(greeting("npm"), "Hello npm");
});
