import { build } from "esbuild";
import { copyFile, writeFile } from "node:fs/promises";

const result = await build({
  entryPoints: ["src/index.js"],
  outfile: "dist/bundle.js",
  bundle: true,
  platform: "node",
  target: "node22",
  format: "esm",
  minify: true,
  legalComments: "eof",
  metafile: true,
  logLevel: "info",
});

await writeFile("dist/metafile.json", JSON.stringify(result.metafile, null, 2) + "\n");
await copyFile("node_modules/slugify/LICENSE", "dist/THIRD-PARTY-LICENSE.txt");
