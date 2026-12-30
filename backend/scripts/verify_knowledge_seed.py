#!/usr/bin/env python3
"""Validate the curated Sotota AI knowledge seed without connecting to a database."""
from __future__ import annotations

import hashlib
import json
import re
from collections import Counter
from pathlib import Path
from urllib.parse import urlparse

ROOT = Path(__file__).resolve().parents[1]
SEED = ROOT / "data" / "ai_knowledge_seed.json"

payload = json.loads(SEED.read_text(encoding="utf-8"))
links = payload.get("source_links", [])
docs = payload.get("knowledge_documents", [])
qas = payload.get("knowledge_qas", [])
errors: list[str] = []

urls = [str(item.get("url", "")).strip() for item in links]
if len(urls) != len(set(urls)):
    errors.append("Duplicate source URLs found.")
for item in links:
    parsed = urlparse(item.get("url", ""))
    if parsed.scheme != "https" or not parsed.hostname:
        errors.append(f"Invalid/non-HTTPS source URL: {item.get('url', '')}")
    if "facebook.com" in (parsed.hostname or "") and item.get("fetch_status") != "manual_review_required":
        errors.append(f"Facebook source must remain manual review: {item.get('url', '')}")

valid_trust = {"verified_business", "public_business", "external_reference", "shop_manual", "reference"}
for item in docs:
    content = str(item.get("content", "")).strip()
    title = str(item.get("title", "")).strip()
    if not title or len(content) < 80:
        errors.append(f"Document has missing title or insufficient content: {title!r}")
    if item.get("trust_level", "reference") not in valid_trust:
        errors.append(f"Unknown trust level for document: {title}")
    if item.get("trust_level") == "external_reference" and not item.get("source_url"):
        errors.append(f"External-reference document has no source URL: {title}")
    if "facebook.com" in (item.get("source_url") or ""):
        errors.append(f"A Facebook source was incorrectly treated as an ingested document: {title}")
    if re.search(r"(?:৳|\bBDT\s*|\bTk\.?\s*)\s*\d", content, re.IGNORECASE):
        errors.append(f"Possible monetary quote found in document: {title}")
    if item.get("trust_level") == "external_reference" and item.get("is_approved") and not any(
        link.get("url") == item.get("source_url") for link in links
    ):
        errors.append(f"Approved external document source is not registered: {title}")

questions = [str(item.get("question", "")).strip().casefold() for item in qas]
if len(questions) != len(set(questions)):
    errors.append("Duplicate FAQ questions found.")
for item in qas:
    if not item.get("question", "").strip() or not item.get("answer", "").strip():
        errors.append("FAQ item has an empty question or answer.")
    if re.search(r"(?:৳|\bBDT\s*|\bTk\.?\s*)\s*\d", item.get("answer", ""), re.IGNORECASE):
        errors.append(f"Possible monetary quote found in FAQ: {item.get('question', '')}")

counts = payload.get("research_metadata", {}).get("counts", {})
actual = {"source_links": len(links), "knowledge_documents": len(docs), "knowledge_qas": len(qas)}
if counts != actual:
    errors.append(f"research_metadata counts do not match: expected {actual}, found {counts}")

# Check content digests deterministically so the Flask seed command can deduplicate documents.
for item in docs:
    digest = hashlib.sha256(item["content"].encode("utf-8")).hexdigest()
    if item.get("content_sha256") and item.get("content_sha256") != digest:
        errors.append(f"Stale content hash in document: {item.get('title')}")

if errors:
    for error in errors:
        print("[FAIL]", error)
    raise SystemExit(1)

print(f"[OK] Unique HTTPS source links: {len(links)}")
print(f"[OK] Knowledge documents: {len(docs)} ({sum(bool(x.get('is_active', True) and x.get('is_approved')) for x in docs)} active/approved)")
print(f"[OK] Local FAQ pairs: {len(qas)}")
print(f"[OK] Facebook links remain manual review: {sum('facebook.com' in x['url'] for x in links)}")
print("[OK] No price values, source-trust or metadata-count issues detected")
