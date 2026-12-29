#!/usr/bin/env python3
"""Static release checks for the Sotota Machineries Flask backend.

Run from the backend directory with:
    python scripts/verify_release.py

This verifies syntax/template compilation only; it does not replace live
PostgreSQL, OpenAI, Cloudinary, booking, or browser testing.
"""
from __future__ import annotations

import ast
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TEMPLATE_DIR = ROOT / "templates"
REQUIRED = [
    ROOT / "app.py",
    ROOT / "models.py",
    ROOT / "ai_support.py",
    ROOT / "migrations" / "004_feedback_catalog_bilingual_and_reviews.sql",
    ROOT / "static" / "css" / "style.css",
    ROOT / "static" / "css" / "assistant.css",
    ROOT / "static" / "js" / "main.js",
    ROOT / "static" / "js" / "assistant.js",
]

errors: list[str] = []
notes: list[str] = []

for path in REQUIRED:
    if not path.is_file():
        errors.append(f"Missing required file: {path.relative_to(ROOT)}")

for path in (ROOT / "app.py", ROOT / "models.py", ROOT / "ai_support.py"):
    if path.is_file():
        try:
            ast.parse(path.read_text(encoding="utf-8"), filename=str(path))
        except SyntaxError as exc:
            errors.append(f"Python syntax error in {path.name}:{exc.lineno}: {exc.msg}")

try:
    from jinja2 import Environment, FileSystemLoader, StrictUndefined

    env = Environment(loader=FileSystemLoader(str(TEMPLATE_DIR)))
    templates = sorted(env.list_templates())
    for name in templates:
        try:
            env.get_template(name)
        except Exception as exc:  # Jinja TemplateSyntaxError and include errors
            errors.append(f"Template error in {name}: {type(exc).__name__}: {exc}")
    notes.append(f"Jinja templates compiled: {len(templates) - sum('Template error in ' in x for x in errors)}/{len(templates)}")
except Exception as exc:
    errors.append(f"Could not run Jinja template checks: {type(exc).__name__}: {exc}")

node = shutil.which("node")
if node:
    for rel in ("static/js/main.js", "static/js/assistant.js"):
        result = subprocess.run([node, "--check", str(ROOT / rel)], capture_output=True, text=True)
        if result.returncode:
            errors.append(f"JavaScript syntax error in {rel}: {(result.stderr or result.stdout).strip()}")
    notes.append("JavaScript syntax checks: passed")
else:
    notes.append("JavaScript syntax checks: skipped (Node.js not installed)")

try:
    import tinycss2
    css = (ROOT / "static/css/style.css").read_text(encoding="utf-8")
    parsed = tinycss2.parse_stylesheet(css, skip_comments=True, skip_whitespace=True)
    css_errors = [node for node in parsed if node.type == "error"]
    if css_errors:
        errors.extend(f"CSS parse error: {item.message}" for item in css_errors)
    notes.append(f"CSS top-level rules parsed: {len(parsed)}")
except ImportError:
    notes.append("CSS parser check: skipped (tinycss2 not installed)")

migration = (ROOT / "migrations" / "004_feedback_catalog_bilingual_and_reviews.sql")
if migration.is_file():
    sql = migration.read_text(encoding="utf-8").lower()
    for expected in ("begin;", "commit;", "add column if not exists", "on conflict (category_id, slug) do nothing"):
        if expected not in sql:
            errors.append(f"Migration safety/content check missing: {expected}")
    for dangerous in ("truncate table", "drop table", "delete from products", "delete from reviews"):
        if dangerous in sql:
            errors.append(f"Unexpected destructive SQL found in V3.2 migration: {dangerous}")
    notes.append("V3.2 migration structure: checked")

for note in notes:
    print(f"[OK] {note}")
for error in errors:
    print(f"[FAIL] {error}", file=sys.stderr)

if errors:
    print(f"Release checks failed: {len(errors)} issue(s).", file=sys.stderr)
    raise SystemExit(1)

print("Release static checks passed. Live-service tests are still required after deployment.")
