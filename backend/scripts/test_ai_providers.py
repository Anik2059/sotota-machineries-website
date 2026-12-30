#!/usr/bin/env python3
"""Safe AI provider configuration check.

Default mode checks configuration only. Pass --live to send a tiny generic
"reply OK" prompt. The live check never sends store/customer content. Groq is
skipped unless GROQ_ZDR_CONFIRMED=true.
"""
from __future__ import annotations

import argparse
import os
import sys

from ai_provider_router import call_gemini, call_groq, provider_status


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--live", action="store_true", help="send a minimal generic test request to configured providers")
    args = parser.parse_args()
    status = provider_status()
    print("Provider configuration (secret values are never displayed):")
    for name in ("groq", "gemini"):
        item = status[name]
        print(f"- {name}: configured={item['configured']}, available={item['available']}, cooldown={item['cooldown_seconds']}s")
    print(f"- Groq Global ZDR confirmed: {status['groq']['privacy_gate_confirmed']}")
    print(f"- Local FAQ: {'enabled' if os.getenv('AI_LOCAL_FAQ_ENABLED', 'true').lower() == 'true' else 'disabled'}")
    if not args.live:
        print("Configuration check complete. Use --live only when you want to consume a tiny amount of provider quota.")
        return 0

    failures = 0
    prompt = [{"role": "user", "content": "Reply with exactly: OK"}]
    if status["groq"]["configured"]:
        if not status["groq"]["privacy_gate_confirmed"]:
            print("SKIP groq: enable Global ZDR and set GROQ_ZDR_CONFIRMED=true first.")
        else:
            try:
                text = call_groq("You are a test endpoint. Reply briefly.", prompt)
                print(f"PASS groq: {text[:80]!r}")
            except Exception as exc:
                failures += 1
                print(f"FAIL groq: {type(exc).__name__}: {exc}")
    else:
        print("SKIP groq: no GROQ_API_KEY configured.")
    if status["gemini"]["configured"]:
        try:
            text = call_gemini("Public test only.", prompt)
            print(f"PASS gemini: {text[:80]!r}")
        except Exception as exc:
            failures += 1
            print(f"FAIL gemini: {type(exc).__name__}: {exc}")
    else:
        print("SKIP gemini: no GEMINI_API_KEY configured.")
    return 1 if failures else 0


if __name__ == "__main__":
    raise SystemExit(main())
