# Task 7.4 — CI/CD, Build Tools, and DevSecOps

The two diagrams show the same delivery lifecycle with different controls.
The baseline follows a change from planning to production and back into the
backlog. The DevSecOps version adds preventive controls, release gates, supply
chain verification, and incident response throughout that cycle.

- `diagrams/ci-cd.svg` and `diagrams/devsecops.svg` are the vector diagrams.
- `render_diagrams.py` is the diagram source and uses the Python standard library.
- `evidence/diagram-render.png` records the local diagram generation.
- The separate report explains each stage and the role of the build tools.

To regenerate the SVG files from this directory, run:

```sh
python3 render_diagrams.py
```

The diagrams describe an example pipeline design. They can be opened directly
in a browser or vector editor. The design uses a versioned artifact throughout
promotion and separates build, test, release authorization, and deployment.

References:

- [NIST Secure Software Development Framework](https://csrc.nist.gov/pubs/sp/800/218/final)
- [GitHub Actions deployment environments](https://docs.github.com/en/actions/concepts/workflows-and-actions/deployment-environments)
