const { execFileSync } = require("node:child_process");
const { copyFileSync, mkdirSync } = require("node:fs");

execFileSync(process.execPath, ["--check", "src/hello.js"], { stdio: "inherit" });
mkdirSync("build", { recursive: true });
mkdirSync("artifacts", { recursive: true });
copyFileSync("src/hello.js", "build/hello.js");
console.log("Syntax checked and staged build/hello.js");
