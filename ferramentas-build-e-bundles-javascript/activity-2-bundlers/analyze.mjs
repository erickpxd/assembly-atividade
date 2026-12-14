import { readFile, stat } from "node:fs/promises";

const metadata = JSON.parse(await readFile("dist/metafile.json", "utf8"));
const output = metadata.outputs["dist/bundle.js"];
const localSources = Object.entries(metadata.inputs)
  .filter(([name]) => name.startsWith("src/"));
const localBytes = localSources.reduce((total, [, info]) => total + info.bytes, 0);

console.log(`Local source files: ${localBytes} bytes (${localSources.length} files)`);
console.log(`Bundle: ${(await stat("dist/bundle.js")).size} bytes`);
console.log(`External runtime imports: ${output.imports.length}`);
console.log("Inputs included in dist/bundle.js:");
for (const [path, info] of Object.entries(output.inputs)) {
  console.log(`  ${path}: ${info.bytesInOutput} output bytes`);
}
