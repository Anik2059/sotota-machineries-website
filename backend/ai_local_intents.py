"""Deterministic, source-safe answers for common Sotota customer intents.

This module intentionally has no Flask/SQLAlchemy dependency so its safety and
intent behaviour can be unit-tested without API credentials or a database.
"""
from __future__ import annotations

import re


def _normalise(text: str) -> str:
    return re.sub(r"[^a-z0-9\u0980-\u09ff ]+", " ", str(text or "").lower()).strip()


def answer_known_intent(message: str, language: str = "en") -> str | None:
    """Return a conservative local answer for high-confidence shop intents."""
    text = _normalise(message)
    lang = (language or "en").lower()
    bn = lang == "bn"
    banglish = lang == "banglish"

    # Categories: describe broad store sections, never imply every SKU is stocked.
    category_signal = any(term in text for term in (
        "what types", "what products", "product categories", "which categories",
        "what machinery", "what do you sell", "what can i find", "categories of",
        "কী কী পণ্য", "কি কি পণ্য", "কী কী ধরনের পণ্য", "কি কি ধরনের পণ্য", "ধরনের পণ্য",
        "কোন কোন পণ্য", "পণ্যের বিভাগ", "পণ্যের ক্যাটাগরি", "কী ধরনের যন্ত্র", "কি ধরনের যন্ত্র", "কোন কোন বিভাগ",
    ))
    if category_signal:
        if bn:
            return (
                "আমাদের ওয়েবসাইটে প্রধান পণ্য বিভাগগুলো হলো: ডিজেল ইঞ্জিন ও স্যালো/শ্যালো মেশিন, "
                "পাওয়ার টিলার ও মিনি পাওয়ার টিলার, জেনারেটর, জেট/সেন্ট্রিফিউগাল/সাবমার্সিবল পাম্প, "
                "ইলেকট্রিক ও ভাইব্রেটর মোটর, ডিজেল ইঞ্জিন অয়েল ও গিয়ার অয়েল, হোম ও কিচেন পণ্য, "
                "প্লাস্টিক/uPVC ও GI ফিটিংস, PVC/uPVC/HDPE পাইপ এবং টিউবওয়েল। "
                "এগুলো পণ্যের বিভাগ; প্রতিটি নির্দিষ্ট মডেলের বর্তমান স্টক আলাদাভাবে যাচাই করতে হবে। "
                "আপনি কোন কাজের জন্য পণ্য খুঁজছেন?"
            )
        if banglish:
            return (
                "Amader product section-e diesel engine o salo/shallow machine, power tiller, generator, "
                "jet/centrifugal/submersible pump, electric motor, engine/gear oil, home-kitchen items, "
                "plastic/uPVC o GI fittings, PVC/uPVC/HDPE pipe ebong tubewell ache. "
                "Eta category list—prottek model-er current stock alada kore confirm korte hobe. "
                "Apni kon kajer jonno product khujchen?"
            )
        return (
            "Our product sections cover diesel engines and salo/shallow machines; power tillers and mini power tillers; "
            "generators; jet, centrifugal and submersible pumps; electric and vibrator motors; diesel engine and gear oils; "
            "home and kitchen items; plastic/uPVC and GI fittings; PVC/uPVC/HDPE pipes; and tubewells. "
            "These are category groups, not a promise that every model is currently in stock. Exact models and availability "
            "must be checked against the live Sotota catalogue or confirmed by the shop. What job are you buying for?"
        )

    # Pedrollo policy must win over generic contact/address intent.
    if "pedrollo" in text and any(term in text for term in (
        "stock", "available", "regular", "keep", "order", "pre order", "preorder", "purchase",
        "স্টক", "পাওয়া", "পাওয়া", "অর্ডার", "প্রি",
    )):
        if bn:
            return (
                "সততা মেশিনারিজের নীতিমালা অনুযায়ী Pedrollo পাম্প নিয়মিত শেলফ-স্টক নয়; এটি প্রি-অর্ডারের মাধ্যমে আনা হয়। "
                "আপনার পছন্দের সঠিক মডেল/HP এবং ব্যবহারের তথ্য দিন। দোকানের টিম মডেল, অর্ডার প্রক্রিয়া ও সম্ভাব্য সময় যাচাই করে জানাবে। "
                "আগাম জমার পরিমাণ বা নির্দিষ্ট ডেলিভারি তারিখ এখানে নিশ্চিত করা যাচ্ছে না। যোগাযোগ: +880 1921-515615।"
            )
        if banglish:
            return (
                "Sotota Machineries-er policy onujayi Pedrollo regular shelf stock noy; pre-order-er maddhome ana hoy. "
                "Apnar exact model/HP ebong use-case janan. Shop team order process o possible timeline confirm korbe. "
                "Advance amount ba fixed delivery date ekhane guarantee kora jabe na. Call/WhatsApp: +880 1921-515615."
            )
        return (
            "Under M/s Sotota Machineries' policy, Pedrollo pumps are pre-order only and are not regular shelf stock. "
            "Please share the exact model/HP and intended use. The shop team will confirm whether that model can be ordered, "
            "the current process and the expected timeline. I cannot promise an advance amount or delivery date. "
            "Call/WhatsApp +880 1921-515615 or submit Send Query."
        )

    # Pump-selection intent: gather requirements rather than recommend from land size alone.
    pump_signal = any(term in text for term in ("pump", "পাম্প"))
    irrigation_signal = any(term in text for term in (
        "irrigation", "agricultur", "land", "bigha", "bighas", "acre", "field", "সেচ", "জমি", "বিঘা", "খেত",
    ))
    selection_signal = any(term in text for term in (
        "recommend", "which", "need", "suitable", "choose", "select", "help me", "কোন", "লাগবে", "উপযুক্ত", "পরামর্শ",
    ))
    if pump_signal and irrigation_signal and selection_signal:
        if bn:
            return (
                "শুধু জমির পরিমাণ দেখে সঠিক সেচ পাম্প নির্ধারণ করা যায় না। আগে দুটি বিষয় জানাবেন? "
                "১) পানির উৎস কী—পুকুর/নদী, অগভীর কূপ নাকি গভীর বোর? পানির স্তর বা মোট কত উঁচুতে পানি তুলতে হবে? "
                "২) আপনার বিদ্যুৎ সিঙ্গেল-ফেজ, থ্রি-ফেজ, নাকি ডিজেল ইঞ্জিন আছে; এবং পাইপের ব্যাস/পানির দূরত্ব কত? "
                "এরপর টেকনিশিয়ান flow ও head মিলিয়ে মডেল যাচাই করবেন।"
            )
        if banglish:
            return (
                "Shudhu jomir poriman diye thik pump select kora jay na. Duita bishoy janaben? "
                "1) Panir source ki—pukur/nodi, shallow well, na deep bore; pani koto depth theke tulte hobe? "
                "2) Apnar single-phase, three-phase electricity, naki diesel engine ache; pipe size o pani koto dur/uchute nite hobe? "
                "Tarpor technician flow-head match kore model verify korben."
            )
        return (
            "Land area alone is not enough to size an irrigation pump safely. Could you tell me two things? "
            "1) Is the water source a pond/canal/river, a shallow well or a deep bore, and roughly how deep is the water? "
            "2) Do you have single-phase electricity, three-phase electricity or a diesel engine, and what pipe size/delivery distance do you need? "
            "A technician should then match the required flow and total head to a verified pump curve."
        )

    # Diesel-engine selection and horsepower education; exclude oil questions.
    diesel_engine_signal = "diesel" in text and "engine" in text and not any(t in text for t in ("oil", "lubricant", "তেল", "অয়েল"))
    hp_signal = any(term in text for term in ("horsepower", " hp", "hp ", "power rating", "engine size", "select", "suitable", "irrigation", "কত hp", "হর্সপাওয়ার", "ক্ষমতা"))
    if diesel_engine_signal and hp_signal:
        if bn:
            return (
                "HP (হর্সপাওয়ার) হলো নির্দিষ্ট RPM-এ ইঞ্জিনের যান্ত্রিক শক্তি দেওয়ার একটি রেটিং। শুধু HP দেখে কোন ইঞ্জিন পাম্পের জন্য উপযুক্ত তা বলা যায় না। "
                "দুটি তথ্য জানাবেন? ১) কোন পাম্প/মেশিন চালাবেন—মডেল বা নেমপ্লেট কী? ২) প্রয়োজনীয় RPM এবং কাপলিং/শ্যাফটের ধরন জানা আছে কি? "
                "লোড, কুলিং ও কাজের সময় বিবেচনা করে টেকনিশিয়ানকে মিলিয়ে নিতে হবে।"
            )
        if banglish:
            return (
                "HP mane নির্দিষ্ট RPM-e engine-er mechanical power output-er rating. Shudhu HP diye pump-er sathe engine match kora jay na. "
                "Duita info diben? 1) Kon pump/machine chalaben—model/nameplate ki? 2) Required RPM ebong coupling/shaft type jana ache? "
                "Load, cooling o operating time technician diye verify korte hobe."
            )
        return (
            "Horsepower (HP) is a rating of an engine's mechanical power output at a specified speed. It does not by itself tell us "
            "whether an engine will safely drive a particular pump. Two details will help: 1) What pump or machine will it drive—do you "
            "have its make/model or nameplate? 2) Do you know the required RPM and coupling/shaft arrangement? The technician must also "
            "check load, cooling and duty cycle before confirming a match."
        )

    # Brand-comparison intent: explain selection criteria without unsupported rankings.
    brands = ("rfl", "gazi", "aci", "leo", "orix", "jd", "cbm")
    brand_hits = sum(1 for brand in brands if re.search(rf"\b{brand}\b", text))
    comparison_signal = any(term in text for term in ("difference", "differences", "compare", "comparison", "better", "which brand", "পার্থক্য", "তুলনা", "কোন ব্র্যান্ড"))
    if brand_hits >= 2 and comparison_signal:
        if bn:
            return (
                "শুধু ব্র্যান্ডের নাম দেখে RFL, Gazi, ACI, LEO, ORIX, JD বা CBM-কে ভালো/খারাপ র‍্যাঙ্ক করা ঠিক হবে না—একই ধরনের নির্দিষ্ট মডেলের তথ্য তুলনা করতে হবে। "
                "তুলনার সময় একই duty point-এ flow ও total head, মোটরের HP/ভোল্টেজ/ফেজ, suction ও delivery size, body/impeller material, protection এবং লিখিত warranty/service support দেখুন। "
                "প্রস্তুতকারকের ক্যাটালগ দোকানের স্টক নিশ্চিত করে না। আপনার পানির উৎস ও গভীরতা কত?"
            )
        return (
            "I can't fairly rank RFL, Gazi, ACI, LEO, ORIX, JD or CBM by brand name alone; we need to compare exact models for the same job. "
            "Check the pump curve at the required flow and total head, motor HP/voltage/phase, suction and delivery sizes, body/impeller material, "
            "protection features, and written warranty/service support. Manufacturer catalogues do not confirm Sotota stock. "
            "What is your water source and approximate depth?"
        )

    return None

# Filler words should not outweigh the product and application terms in a long
# natural-language customer question.
_EN_STOPWORDS = {
    "a", "an", "and", "are", "as", "at", "be", "before", "can", "could", "do", "does",
    "for", "from", "give", "have", "help", "how", "i", "in", "is", "it", "me", "my", "of",
    "on", "or", "please", "should", "tell", "that", "the", "their", "there", "this", "to",
    "type", "types", "use", "what", "which", "who", "why", "will", "with", "would", "you",
    "your", "our", "shop", "find", "explain", "different", "right", "now", "currently", "some",
    "about", "all", "also", "need", "want", "looking", "look", "trying", "purchase", "buying",
}
_BN_STOPWORDS = {
    "এবং", "ও", "এই", "সেই", "কি", "কী", "কোন", "কোনো", "করে", "করতে", "জন্য", "আমার",
    "আমাদের", "আপনার", "আপনি", "আমি", "তারা", "এটা", "এখানে", "থেকে", "দিয়ে", "দিয়ে", "হবে",
    "হয়", "হয়", "কীভাবে", "কিভাবে", "একটি", "একটা", "সব", "আর", "তো", "কি কি", "কোন কোন",
}
_TOKEN_ALIASES = {
    "bigha": "land", "bighas": "land", "acre": "land", "acres": "land",
    "machinery": "machine", "machineries": "machine", "machines": "machine",
    "pumps": "pump", "motors": "motor", "engines": "engine", "generators": "generator",
    "fittings": "fitting", "pipes": "pipe", "products": "product", "categories": "category",
    "horsepower": "hp", "recommend": "select", "recommending": "select", "recommendation": "select",
    "recommended": "select", "choose": "select", "choosing": "select", "suitable": "select",
    "agricultural": "agriculture", "irrigations": "irrigation",
    "সেচের": "সেচ", "জমিতে": "জমি", "জমির": "জমি", "পাম্পের": "পাম্প", "পাম্পগুলো": "পাম্প",
}


def faq_tokens(text: str) -> set[str]:
    """Token set for FAQ retrieval, with common fillers removed and simple aliases."""
    tokens = re.findall(r"[a-z0-9]+|[\u0980-\u09ff]+", str(text or "").lower())
    cleaned = set()
    for token in tokens:
        if len(token) <= 1 or token in _EN_STOPWORDS or token in _BN_STOPWORDS:
            continue
        canonical = _TOKEN_ALIASES.get(token, token)
        if canonical not in _EN_STOPWORDS and canonical not in _BN_STOPWORDS:
            cleaned.add(canonical)
    return cleaned


def rank_faq_items(query: str, items, language: str = "en") -> list[tuple[float, int, str, str]]:
    """Rank FAQ ORM objects (or mappings) by content-word coverage.

    Returns (score, overlap_count, answer, question), highest first. A candidate
    must match at least two meaningful terms (one only for a one-term query) and
    at least 25% of the query's meaningful terms. This is deterministic and does
    not send the customer's text to an external provider.
    """
    query_terms = faq_tokens(query)
    if not query_terms:
        return []
    results = []
    for item in items:
        if isinstance(item, dict):
            question = str(item.get("question") or "")
            tags = str(item.get("tags") or "")
            answer = str(item.get("answer") or "")
            item_language = str(item.get("language") or "mixed").lower()
            active = bool(item.get("is_active", True))
        else:
            question = str(getattr(item, "question", "") or "")
            tags = str(getattr(item, "tags", "") or "")
            answer = str(getattr(item, "answer", "") or "")
            item_language = str(getattr(item, "language", "mixed") or "mixed").lower()
            active = bool(getattr(item, "is_active", True))
        if not active or not question or not answer:
            continue
        source_terms = faq_tokens(question + " " + tags)
        overlap = len(query_terms & source_terms)
        min_overlap = 1 if len(query_terms) <= 1 else 2
        coverage = overlap / max(1, len(query_terms))
        if overlap < min_overlap or coverage < 0.25:
            continue
        score = coverage + (0.035 * min(overlap, 5))
        if item_language in {language, "mixed"}:
            score += 0.035
        results.append((score, overlap, answer, question))
    return sorted(results, key=lambda row: (row[0], row[1]), reverse=True)
