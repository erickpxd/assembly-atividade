"""Generate two editable SVG diagrams for the CI/CD lifecycle."""

from html import escape
from pathlib import Path

OUTPUT = Path(__file__).resolve().parent / "diagrams"
WIDTH, HEIGHT = 1320, 820
BOX_WIDTH, BOX_HEIGHT = 345, 135
POSITIONS = [(65, 124), (480, 124), (895, 124),
             (895, 350), (480, 350), (65, 350),
             (65, 576), (480, 576), (895, 576)]

BASELINE = [
    ("Plan", "Define scope, acceptance criteria", "and release goals."),
    ("Code & review", "Open a pull request and review", "the proposed change."),
    ("Build", "Restore locked dependencies and", "produce the build output."),
    ("Test", "Run automated checks and block", "changes when tests fail."),
    ("Package", "Publish a versioned artifact", "and record its checksum."),
    ("Validate in staging", "Promote that exact artifact and", "run smoke and integration tests."),
    ("Approve release", "Record the release decision", "and link the artifact to its commit."),
    ("Deploy", "Roll out gradually, check health", "and roll back if needed."),
    ("Operate & learn", "Monitor service health and", "feed findings into planning."),
]

SECURE = [
    ("Plan & model threats", "Identify assets and threats.", "Set security acceptance criteria."),
    ("Code & review", "Protect branches and review code.", "Check for exposed secrets."),
    ("Build & scan", "Use a constrained build runner.", "Scan code and dependencies."),
    ("Verify security", "Run functional and security tests.", "Block policy violations."),
    ("Attest & sign", "Generate an SBOM and provenance.", "Sign the versioned artifact."),
    ("Verify in staging", "Check signature and provenance.", "Test a controlled environment."),
    ("Approve release", "Check policy, scan results and", "time-limited exceptions."),
    ("Deploy & verify", "Recheck the digest and signature.", "Use limited deployment access."),
    ("Detect & respond", "Monitor alerts and dependencies.", "Contain, patch and learn."),
]

def svg_text(x, y, text, style):
    return f'<text x="{x}" y="{y}" class="{style}">{escape(text)}</text>'

def render(filename, title, stages, accent, feedback, gates):
    elements = [
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{WIDTH}" height="{HEIGHT}" viewBox="0 0 {WIDTH} {HEIGHT}" role="img" aria-label="{escape(title)}">',
        f'''<style>
text {{ font-family: "DejaVu Sans", sans-serif; fill: #14283d; }}
.title {{ font-weight: bold; font-size: 30px; }}
.zone {{ font-size: 16px; font-weight: bold; fill: {accent}; }}
.step {{ font-size: 21px; font-weight: bold; }}
.desc {{ font-size: 17px; fill: #344e68; }}
.note {{ font-size: 17px; fill: #344e68; }}
.path {{ fill: none; stroke: {accent}; stroke-width: 3; marker-end: url(#arrow); }}
</style>
<defs><marker id="arrow" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="4" markerHeight="4" orient="auto-start-reverse"><path d="M0 0 L10 5 L0 10z" fill="{accent}"/></marker></defs>
<rect width="1320" height="820" fill="#fff"/>
<rect x="36" y="105" width="1212" height="173" rx="18" fill="#f0f5fb"/>
<rect x="36" y="331" width="1212" height="173" rx="18" fill="#f0f5fb"/>
<rect x="36" y="557" width="1212" height="173" rx="18" fill="#f0f5fb"/>''',
        svg_text(52, 46, title, "title"),
        f'<path class="path" d="M1240 645 H1280 V83 H237 V114" stroke-dasharray="8 7"/>',
        svg_text(512, 73, feedback, "note"),
    ]

    for x1, y1, x2, y2 in zip(
        (410, 825, 1067, 895, 480, 237, 410, 825),
        (192, 192, 259, 418, 418, 485, 644, 644),
        (470, 885, 1067, 835, 420, 237, 470, 885),
        (192, 192, 340, 418, 418, 566, 644, 644),
    ):
        elements.append(f'<path class="path" d="M{x1} {y1} L{x2} {y2}"/>')

    for index, ((x, y), (stage, line1, line2)) in enumerate(zip(POSITIONS, stages), 1):
        elements.append(
            f'<rect x="{x}" y="{y}" width="{BOX_WIDTH}" height="{BOX_HEIGHT}" '
            f'rx="14" fill="#fff" stroke="{accent}" stroke-width="2"/>'
        )
        elements.extend([
            svg_text(x + 19, y + 32, f"STEP {index}", "zone"),
            svg_text(x + 19, y + 62, stage, "step"),
            svg_text(x + 19, y + 89, line1, "desc"),
            svg_text(x + 19, y + 113, line2, "desc"),
        ])
    for index, note in enumerate(gates):
        elements.append(svg_text(52, 763 + index * 25, note, "note"))
    (OUTPUT / filename).write_text("\n".join(elements) + "\n</svg>\n", encoding="utf-8")

def main():
    OUTPUT.mkdir(exist_ok=True)
    render("ci-cd.svg", "CI/CD lifecycle with build tools", BASELINE, "#174f90",
           "Feedback from production returns to planning",
           ["Failed build or test → fix the code and rerun. Failed staging check → hold the release.",
            "Unhealthy deployment → pause the rollout, restore the previous healthy version, and investigate."])
    render("devsecops.svg", "CI/CD lifecycle with DevSecOps", SECURE, "#15715b",
           "Incidents and new vulnerabilities return to the backlog",
           ["Failed security gate → block promotion and remediate, or use an approved, expiring exception.",
            "Runtime incident → contain, restore a trusted release, investigate the root cause, and retest."])

if __name__ == "__main__":
    main()
