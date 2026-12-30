# Sotota AI local-answer correction — 30 December 2026

## What was wrong

Live customer tests exposed four behaviour gaps:

1. The FAQ matcher counted filler words (for example, “what”, “can”, “the”, “and”) as useful query terms. Long natural questions about irrigation and diesel engines therefore fell below its matching threshold.
2. The fast contact handler matched the word “contact” anywhere in a message. A Pedrollo pre-order question ending with “how can I contact your shop?” was answered with only the shop address.
3. There were no deterministic local answers for a whole-store product-category overview, a diesel-engine horsepower explanation, or objective pump-brand comparison guidance.
4. A provider could return only a `Reference: URL` line, which was not a useful customer answer.

## What this correction changes

- Adds `backend/ai_local_intents.py` with deterministic category, irrigation pump, diesel HP, Pedrollo pre-order and pump-brand-comparison answers in English, Bengali and Banglish where implemented.
- Makes specific product/support intents run before the generic contact response.
- Narrows generic contact detection so product/order context is not swallowed by the address handler.
- Reworks FAQ matching to remove common filler words and normalize straightforward variants such as `bighas` → `land`, `horsepower` → `hp`, and plural product terms.
- Rejects provider responses that contain only references/URLs, allowing the provider router to continue to the next provider.
- Adds eight bilingual FAQ records (four English/Bengali pairs) to the knowledge seed.
- Adds an idempotent data-only SQL patch for those eight FAQ records.

## Customer-safe content rules preserved

- No prices, estimates, discount amounts or deposits are shown.
- Brand/manufacturer references do not confirm Sotota dealership or stock.
- Unknown inventory remains unconfirmed unless the live Sotota product record has an explicit stock status.
- Pump selection asks for water source/depth and power/pipe requirements; it does not size a pump from land area alone.
- Diesel HP is explained as a power rating, not as proof of compatibility with a particular pump.
- Pedrollo is described as pre-order only under the shop owner's policy. No advance amount or delivery date is promised.

## Files in the overlay

- `backend/app.py`
- `backend/ai_support.py`
- `backend/ai_provider_router.py`
- `backend/ai_local_intents.py`
- `backend/data/ai_knowledge_seed.json`
- `backend/data/AI_FAQ_ANSWER_PATCH_2026-12-30.sql`
- `backend/scripts/verify_release.py`
- `backend/tests/test_ai_local_intents.py`
- `backend/tests/test_ai_provider_router.py`

## Database operation

The SQL patch is a data-only transaction that inserts eight missing `knowledge_qas` rows using `WHERE NOT EXISTS`. It does not update or delete existing Q&As, products, stock, bookings, reviews, source links or knowledge documents. Test it on Neon branch `v32-migration-backup` first, verify the inserted FAQ rows, then run the same SQL on `production`.

Do not rerun migrations 004 or 005. This correction requires no schema migration.

## Local verification

Run from `backend/`:

```powershell
python scripts/verify_release.py
python -m unittest discover -s tests -p "test_*.py" -v
```

The source-level suite currently passes 24 tests. This does not prove live provider API calls, production database retrieval, or browser behaviour. Those must be tested after deployment.
