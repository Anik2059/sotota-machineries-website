# Sotota Machineries — Multi-provider AI setup

## Provider order

1. **Groq** — primary, but only when `GROQ_ZDR_CONFIRMED=true`. First enable **Global Zero Data Retention** in Groq Console → Data Controls. The router deliberately skips Groq until this privacy gate is confirmed.
2. **Gemini** — secondary. For unpaid-tier use, requests contain only the current redacted question plus public product/manufacturer context. Previous chat turns, internal shop knowledge documents, and admin-managed Q&A are not sent to Gemini.
3. **Local FAQ** — always-on final fallback. Fixed shop answers and high-confidence admin-entered Q&A are answered locally from Neon without an external provider.

## Privacy and training boundaries

The project has one retrieval/knowledge system, but providers receive different context according to their data terms:

- Groq receives approved catalogue context, verified shop notes and admin Q&A only after the owner confirms Global ZDR.
- Gemini unpaid tier may use submitted content to improve Google products and may involve human review. It receives public manufacturer references and public product information only. Do not add customer data, personal phone/email/address, order or booking information, supplier-confidential information, internal margins, private policies or private admin notes to unpaid Gemini prompts.
- The Gemini integration omits chat history and checks for common personal-data disclosures. It redacts common email and phone patterns. If the current question or any recent user turn appears to disclose contact/order information, the router skips **both** external providers and uses the local FAQ/hand-off. This is a defensive filter, not a guarantee that every sensitive detail can be detected; do not invite customers to submit personal data in chat.
- Admin-managed Q&A is used by local FAQ. It is sent to Groq only after ZDR confirmation; it is deliberately not sent to unpaid Gemini.
- No provider receives order lookup details or customer database records.

## Render Environment variables

Set the following in Render → Service → Environment. Never put values in Git or chat.

| Variable | Suggested value |
|---|---|
| `GROQ_API_KEY` | Groq secret key |
| `GROQ_MODEL` | `openai/gpt-oss-20b` (confirm it is available under your current account's free-plan model list) |
| `GROQ_ZDR_CONFIRMED` | `false` until Global ZDR is enabled; then `true` |
| `GEMINI_API_KEY` | Gemini AI Studio API key |
| `GEMINI_MODEL` | `gemini-3.8-flash` (confirm the model appears as enabled for your AI Studio project) |
| `AI_PROVIDER_TIMEOUT_SECONDS` | `8` |
| `AI_MAX_OUTPUT_TOKENS` | `500` |
| `AI_LOCAL_FAQ_ENABLED` | `true` |

The old `OPENAI_API_KEY` and `OPENAI_MODEL` are no longer used by this router. You may remove the old OpenAI variables from Render after the new providers are verified. Keep both Groq and Gemini projects on their Free tiers; do not add a payment method, link paid billing, or upgrade the plans if the requirement is zero paid API usage. Check the provider console's live project/organization limits before enabling customer traffic. Groq's current Free Plan table lists `openai/gpt-oss-20b`, but the published limits are finite and subject to change; check your own organization's Limits page. Gemini 3.8 Flash lists free input/output tokens on the Free tier, but that tier uses submitted content to improve Google's products.

## Enable Groq Global ZDR

1. Open <https://console.groq.com/settings/data-controls>.
2. Review the data controls and enable **Global Zero Data Retention** for the organization/project serving the Groq key.
3. Save the setting and verify it shows enabled.
4. Only then set `GROQ_ZDR_CONFIRMED=true` in Render.
5. Until then, the application will skip Groq and try Gemini, then local FAQ.

Groq states that Global ZDR opts out of input/output retention for system-reliability and abuse monitoring. Usage metadata is still collected. Some retained-state features such as batches/fine-tuning are incompatible with ZDR. See <https://console.groq.com/docs/your-data>.

## Test the providers

Run from `backend/` after setting local environment variables or using a securely configured shell:

```powershell
python scripts/test_ai_providers.py
```

This checks configuration only and never prints keys. After enabling Groq ZDR, you may perform a minimal live test:

```powershell
python scripts/test_ai_providers.py --live
```

The live test sends only a generic `Reply with exactly: OK` prompt and consumes a small amount of quota. Groq is skipped unless the ZDR flag is true.

## How failover works

- Successful Groq response → return Groq answer.
- Groq error, quota exhaustion, timeout, invalid model or unavailable provider → enter cooldown and try Gemini.
- Gemini receives redacted current question and public-only context. If it fails or a privacy-sensitive question is detected → local FAQ.
- If no approved FAQ matches → the assistant says it cannot verify the answer and offers phone/WhatsApp or Send Query. It does not invent specifications, stock or prices.
- A per-process circuit breaker prevents repeated rapid calls to a failed provider. It is process-local; separate Gunicorn workers maintain separate cooldowns. The server-side request limiter still limits customers.

## Admin knowledge workflow

1. Open `/admin/ai`.
2. Import manufacturer references one at a time and review their content.
3. Approve only accurate, non-price information. Keep internal business procedures marked as verified-business and not for unpaid Gemini.
4. Add manual question/answer entries. These power the local FAQ fallback.
5. Test price refusal, product matching, availability uncertainty, Bangla, English and Banglish.
6. Never add credentials or customer personal records to knowledge documents.

## Current limitations

- Free-tier quotas vary by provider, model, project and account, and can change without notice. A second provider does not guarantee unlimited free usage.
- Circuit-breaker state is per Gunicorn worker and resets on worker restart/deploy.
- Local FAQ answers only high-confidence matching questions and fixed shop facts. Unmatched technical queries are handed to the store team rather than guessed.
- This is retrieval-augmented generation with shared approved knowledge, not fine-tuning or training model weights.
