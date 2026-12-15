# B.7 Week 7 Lab — Build Tools and Bundlers

The two activities use Node.js and npm. The evidence directory contains local
terminal captures. The separate report contains the screenshots and analysis.

## Activity 1 — Build Tools Workshop

From `activity-1-build-tools/`:

```sh
npm ci
npm run build
npm start
npm test
npm run package
tar -tzf artifacts/hello-build-tools-1.0.0.tgz
```

The build script checks JavaScript syntax and stages `build/hello.js`.
The program prints `Hello Build Tools`. The Node.js test runner checks the
default greeting and one custom name. The artifact is
`artifacts/hello-build-tools-1.0.0.tgz`, an npm package archive containing the
staged JavaScript and package metadata.

## Activity 2 — Exploring Bundlers

From `activity-2-bundlers/`:

```sh
npm ci
node src/index.js
npm run build
node dist/bundle.js
npm run analyze
```

esbuild bundles the three application modules and the locked `slugify`
dependency into `dist/bundle.js`. Run the bundle with Node.js. The slugify
license is included in `dist/THIRD-PARTY-LICENSE.txt`. The
`dist/metafile.json` output records which inputs contributed bytes. Both
entry points produce the same three-line report.

References:

- [npm pack](https://docs.npmjs.com/cli/v11/commands/npm-pack/)
- [esbuild build metadata](https://esbuild.github.io/api/#metafile)
