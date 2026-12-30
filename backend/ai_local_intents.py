"""Deterministic, source-safe answers for common Sotota customer intents.

This module intentionally has no Flask/SQLAlchemy dependency so its safety and
intent behaviour can be unit-tested without API credentials or a database.
"""
from __future__ import annotations

import re


def _normalise(text: str) -> str:
    return re.sub(r"[^a-z0-9\u0980-\u09ff ]+", " ", str(text or "").lower()).strip()



def answer_assistant_identity(message: str, language: str = "en") -> str | None:
    """Introduce the Sotota virtual assistant for greetings and identity questions.

    This response is deterministic and is designed to run before FAQ retrieval or
    external providers so simple identity questions never fall through to
    "I don't have a verified answer".
    """
    text = _normalise(message)
    if not text:
        return None

    greeting_phrases = {
        "hi", "hello", "hey", "salam", "assalamu alaikum", "assalamualaikum",
        "good morning", "good afternoon", "good evening",
        "হাই", "হ্যালো", "সালাম", "আসসালামু আলাইকুম",
    }
    english_identity_phrases = (
        "who are you", "what are you", "what is your name", "whats your name",
        "are you a real person", "are you human", "are you a person",
        "are you a bot", "are you ai", "are you an ai", "what can you do",
        "what can you help", "how can you help", "how may you help",
    )
    bengali_identity_phrases = (
        "আপনি কে", "তুমি কে", "তোমরা কারা", "আপনারা কারা", "আপনার নাম",
        "তোমার নাম", "আপনি কি মানুষ", "আপনি কী মানুষ", "আপনি কি এআই",
        "আপনি কী এআই", "আপনি কি বট", "আপনি কীভাবে সাহায্য করতে পারেন",
        "আপনি কিভাবে সাহায্য করতে পারেন", "আপনি কী করতে পারেন",
    )
    banglish_identity_phrases = (
        "apni ke", "tumi ke", "tomra kara", "apnara kara", "apnar nam",
        "tomar nam", "apni ki manush", "tumi ki manush", "apni ki ai",
        "apni ki bot", "apni ki korte paren", "tumi ki korte paro",
        "apni kivabe help korte paren", "apni kivabe sahajjo korte paren",
    )

    is_greeting = text in greeting_phrases
    is_identity = any(phrase in text for phrase in english_identity_phrases + bengali_identity_phrases + banglish_identity_phrases)
    if not (is_greeting or is_identity):
        return None

    lang = (language or "en").lower()
    if lang == "bn":
        return (
            "আসসালামু আলাইকুম! আমি মেসার্স সততা মেশিনারিজ, জামালপুরের ভার্চুয়াল AI সহকারী—মানুষ কর্মী নই। "
            "পানির পাম্প, ডিজেল ইঞ্জিন, জেনারেটর, মোটর, কৃষি যন্ত্রপাতি, পণ্যের বিভাগ এবং ডেলিভারি-সংক্রান্ত তথ্য দিতে পারি। "
            "আমি বাংলা, English অথবা Banglish-এ উত্তর দিতে পারি। নির্দিষ্ট পণ্যের স্টক, দাম, অর্ডার বা কারিগরি নির্বাচন "
            "দোকানের টিমের মাধ্যমে নিশ্চিত করতে হবে। কীভাবে সাহায্য করতে পারি?\n"
            "যোগাযোগ: +880 1921-515615 | info.sototamachineries@gmail.com"
        )
    if lang == "banglish":
        return (
            "Assalamu Alaikum! Ami M/s Sotota Machineries, Jamalpur-er virtual AI assistant—ami human staff noi. "
            "Water pump, diesel engine, generator, motor, agricultural machinery, product category o delivery information niye help korte pari. "
            "Ami Bangla, English ba Banglish-e reply dite pari. Exact stock, price, order ba technical selection shop team-er sathe confirm korte hobe. "
            "Apnake kivabe help korte pari?\n"
            "Call/WhatsApp: +880 1921-515615 | info.sototamachineries@gmail.com"
        )
    return (
        "Hello! I’m the virtual AI assistant for M/s Sotota Machineries in Jamalpur—not a human staff member. "
        "I can help with information about water pumps, diesel engines, generators, motors, agricultural machinery, product categories and delivery. "
        "I can reply in English, বাংলা or Banglish. Exact stock, prices, orders and technical product selection must be confirmed with the shop team. "
        "How can I help you today?\n"
        "Call/WhatsApp: +880 1921-515615 | info.sototamachineries@gmail.com"
    )

def answer_known_intent(message: str, language: str = "en") -> str | None:
    """Return a conservative local answer for high-confidence shop intents."""
    text = _normalise(message)
    lang = (language or "en").lower()
    bn = lang == "bn"
    banglish = lang == "banglish"

    # A customer asking for business details should receive the complete, consistent
    # contact card in one answer, not only the address or only the opening hours.
    contact_groups = {
        "address": ("address", "location", "ঠিকানা", "অবস্থান"),
        "phone": ("phone", "whatsapp", "call", "ফোন", "হোয়াটসঅ্যাপ", "হোয়াটসঅ্যাপ"),
        "email": ("email", "ইমেইল", "ইমেল"),
        "hours": ("opening", "hours", "open time", "closing", "close", "closed", "weekly", "খোলা", "সময়", "সময়", "বন্ধ"),
    }
    requested_groups = sum(
        1 for terms in contact_groups.values() if any(term in text for term in terms)
    )
    explicit_contact_card = any(term in text for term in (
        "contact details", "contact information", "store details", "shop details",
        "দোকানের তথ্য", "যোগাযোগের তথ্য", "যোগাযোগের বিস্তারিত",
    ))
    if requested_groups >= 2 or explicit_contact_card:
        if bn:
            return (
                "মেসার্স সততা মেশিনারিজের ঠিকানা: স্টেশন রোড, জামালপুর সদর, জামালপুর, বাংলাদেশ ২০০০।\n"
                "ফোন/WhatsApp: +880 1921-515615\n"
                "ইমেইল: info.sototamachineries@gmail.com\n"
                "খোলার সময়: সোমবার–বৃহস্পতিবার এবং শনিবার–রবিবার সকাল ১০টা থেকে রাত ১০টা। "
                "শুক্রবার সাপ্তাহিক বন্ধ।\n"
                "দূর থেকে আসার আগে ফোন করে নিশ্চিত করে নিতে পারেন।"
            )
        if banglish:
            return (
                "M/s Sotota Machineries-er address: Station Road, Jamalpur Sadar, Jamalpur, Bangladesh 2000.\n"
                "Phone/WhatsApp: +880 1921-515615\n"
                "Email: info.sototamachineries@gmail.com\n"
                "Opening hours: Monday–Thursday and Saturday–Sunday, 10 AM–10 PM. Friday weekly closed.\n"
                "Dure theke ashar age phone kore confirm kore nite paren."
            )
        return (
            "M/s Sotota Machineries\n"
            "Address: Station Road, Jamalpur, Jamalpur Sadar Upazila, Bangladesh 2000.\n"
            "Phone/WhatsApp: +880 1921-515615\n"
            "Email: info.sototamachineries@gmail.com\n"
            "Opening hours: Monday–Thursday and Saturday–Sunday, 10:00 AM–10:00 PM. Friday closed.\n"
            "Please call before travelling to confirm."
        )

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

    # Beginner guidance should teach the process rather than repeat a bare pair of questions.
    pump_signal = any(term in text for term in ("pump", "পাম্প"))
    beginner_signal = any(term in text for term in (
        "step by step", "step-by-step", "new customer", "beginner", "do not understand", "don't understand",
        "guide me", "what information should i provide", "how to choose", "ধাপে ধাপে", "নতুন গ্রাহক",
        "বুঝি না", "কী তথ্য", "কি তথ্য", "কী কী তথ্য", "কিভাবে নির্বাচন", "কীভাবে নির্বাচন",
    ))
    if pump_signal and beginner_signal:
        if bn:
            return (
                "অবশ্যই—সহজভাবে ধাপে ধাপে এগোনো যাক:\n"
                "১) পানির উৎস: পুকুর/নদী, খাল, অগভীর কূপ নাকি গভীর বোর? পানির স্তর বা পাম্পের অবস্থান থেকে পানির উচ্চতার পার্থক্য কত?\n"
                "২) পানি কোথায় নিতে হবে: আনুমানিক দূরত্ব, উচ্চতা এবং পাইপের ব্যাস কত?\n"
                "৩) ব্যবহার: কোন ফসল/কাজে এবং কত সময়ে কত পানি দরকার?\n"
                "৪) শক্তির উৎস: সিঙ্গেল-ফেজ, থ্রি-ফেজ নাকি ডিজেল?\n"
                "প্রথমে আমাকে শুধু দুটি তথ্য দিন: পানির উৎস ও আনুমানিক গভীরতা; আর আপনার বিদ্যুৎ/ডিজেলের ব্যবস্থা কী। "
                "এরপর টেকনিশিয়ান প্রয়োজনীয় পানির প্রবাহ (flow) ও মোট উচ্চতা/চাপের চাহিদা (total head) মিলিয়ে উপযুক্ত মডেল যাচাই করবেন। "
                "শুধু জমির পরিমাণ বা HP দেখে পাম্প নিশ্চিত করা যায় না।"
            )
        if banglish:
            return (
                "Obosshoi—easy vabe step by step dekhi:\n"
                "1) Panir source ki—pukur/nodi, canal, shallow well, na deep bore? Panir level koto niche?\n"
                "2) Pani kothay niben—approx distance, height difference, ar pipe-er size koto?\n"
                "3) Use-case—kon foshol/kaj, ebong koto pani dorkar?\n"
                "4) Power—single-phase, three-phase, naki diesel?\n"
                "Age amake duita info din: panir source/depth, ar apnar power source. Tarpor technician required flow o total head match kore model verify korben. "
                "Shudhu jomir poriman ba HP diye pump confirm kora jay na."
            )
        return (
            "Absolutely. Here is a simple step-by-step way to choose safely:\n"
            "1) Water source: pond/river/canal, shallow well or deep bore; estimate the water level/depth.\n"
            "2) Delivery route: approximate pipe distance, height difference and pipe diameter.\n"
            "3) Use: crop/application and how much water is needed over what time.\n"
            "4) Power: single-phase, three-phase or diesel.\n"
            "To start, tell me just two things: your water source and approximate depth, plus your available power source. "
            "A technician must then match required flow and total head to a verified pump curve. Land area or HP alone cannot confirm the right pump."
        )

    # Pump-selection intent: gather requirements rather than recommend from land size alone.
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
        hp_values = re.findall(r"\b(5|7|10|12)\s*hp\b", text)
        comparing_hp = len(set(hp_values)) >= 2 or any(term in text for term in (
            "nibo naki", "which is better", "difference between", "compare", "পার্থক্য", "নেব", "নাকি",
        ))
        if bn:
            comparison = (
                "5 HP, 7 HP, 10 HP ও 12 HP—এই সংখ্যাগুলো নির্দিষ্ট RPM-এ ইঞ্জিনের rated power বোঝায়। "
                "একই শর্তে 7 HP-এর rated output 5 HP-এর চেয়ে বেশি; 10 HP, 7 HP-এর চেয়ে বেশি; আর 12 HP এই তালিকায় সর্বোচ্চ rated output। "
                "তবে বেশি HP মানেই আপনার মেশিনের জন্য সঠিক ইঞ্জিন নয়।"
                if comparing_hp else
                "HP (হর্সপাওয়ার) হলো নির্দিষ্ট RPM-এ ইঞ্জিনের যান্ত্রিক শক্তির রেটিং। শুধু HP দেখে ইঞ্জিন নির্বাচন করা নিরাপদ নয়।"
            )
            return (
                comparison + "\n"
                "সঠিক নির্বাচন করতে দুটি তথ্য দিন: ১) কোন পাম্প/মেশিন চালাবেন—মডেল বা নেমপ্লেট কী? "
                "২) প্রয়োজনীয় RPM এবং কাপলিং/শ্যাফটের ধরন জানা আছে কি? "
                "লোড, কুলিং ও দৈনিক কাজের সময় দেখে টেকনিশিয়ানকে চূড়ান্ত মিল যাচাই করতে হবে।"
            )
        if banglish:
            comparison = (
                "5 HP, 7 HP, 10 HP ar 12 HP holo specified RPM-e engine-er rated power. Same condition-e 7 HP-er rated output 5 HP-er cheye beshi, "
                "10 HP 7 HP-er cheye beshi, ar ei list-e 12 HP shobcheye beshi rated output dey. Kintu beshi HP mane apnar machine-er jonno automatically thik noy."
                if comparing_hp else
                "HP mane specified RPM-e engine-er mechanical power-er rating. Shudhu HP dekhe engine select kora safe noy."
            )
            return (
                comparison + "\n"
                "Duita info diben? 1) Kon pump/machine chalaben—model/nameplate ki? 2) Required RPM ebong coupling/shaft type jana ache? "
                "Load, cooling o daily operating time technician diye verify korte hobe."
            )
        comparison = (
            "5 HP, 7 HP, 10 HP and 12 HP are rated engine-power levels at a specified RPM. Under comparable conditions, "
            "7 HP has a higher rated output than 5 HP; 10 HP is higher than 7 HP; and 12 HP is the highest of these four. "
            "That does not mean the largest engine is automatically right for your machine."
            if comparing_hp else
            "Horsepower (HP) is a rating of an engine's mechanical power output at a specified speed. HP alone is not enough to select an engine safely."
        )
        return (
            comparison + "\n"
            "Please share two details: 1) What pump or machine will the engine drive—do you have its make/model or nameplate? "
            "2) What RPM and coupling/shaft arrangement does it require? A technician must also check load, cooling and duty cycle before confirming a match."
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

_BANGLISH_MARKERS = {
    "amar", "amader", "apnar", "apni", "ami", "ekta", "dorkar", "nibo", "niben", "naki",
    "valo", "bhalo", "jonno", "ache", "ase", "nai", "pani", "jomir", "jomi", "hobe",
    "korbo", "korte", "chai", "lagbe", "kemon", "konta", "kontar", "kibhabe", "ki",
    "pawa", "jabe", "parbo", "chalabo", "kinbo", "diben", "janaben", "theke",
    "tumi", "tomar", "tomader", "apnara", "kara", "ke", "nam", "manush",
    "sahajjo", "help", "korben", "parben", "paren", "paro", "korte", "kivabe",
}


def detect_customer_language(message: str, requested_language: str = "en") -> str:
    """Prefer the language actually used in the current message over a stale UI setting."""
    raw = str(message or "")
    bengali_chars = re.findall(r"[\u0980-\u09ff]", raw)
    if len(bengali_chars) >= 2:
        return "bn"
    words = set(re.findall(r"[a-z]+", raw.lower()))
    if len(words & _BANGLISH_MARKERS) >= 2:
        return "banglish"
    requested = str(requested_language or "en").strip().lower()
    return requested if requested in {"en", "bn", "banglish"} else "en"


_STOCK_MARKERS = (
    "in stock", "stock", "currently have", "do you have", "available", "availability",
    "can i order", "can we order", "order it today", "buy it today", "stock ache", "ache kina",
    "pawa jabe", "paowa jabe", "mজুদ", "স্টক", "মজুদ", "পাওয়া যাবে", "পাওয়া যাবে", "আছে কি",
    "অর্ডার করা যাবে", "আজই অর্ডার", "এখন পাওয়া যাবে",
)
_STOCK_FILLERS = {
    "do", "you", "your", "our", "shop", "store", "currently", "have", "has", "is", "the", "a", "an",
    "in", "stock", "available", "availability", "today", "can", "i", "we", "it", "order", "buy", "get",
    "please", "confirm", "tell", "me", "whether", "if", "there", "any", "now", "on", "for", "my", "at",
    "this", "that", "same", "exact", "model", "water", "pump", "pumps", "machine", "machinery", "engine",
    "generator", "motor", "product", "item", "টী", "স্টক", "আছে", "কি", "এখন", "আজ", "অর্ডার",
    "পাওয়া", "পাওয়া", "যাবে", "করতে", "পারব", "পারবো",
}
_KNOWN_STOCK_BRANDS = {"rfl", "gazi", "aci", "leo", "orix", "jd", "cbm", "pedrollo", "yc"}
_GENERAL_PRODUCT_TERMS = {
    "pump", "pumps", "engine", "engines", "generator", "generators", "motor", "motors",
    "machine", "machinery", "product", "item", "pipe", "pipes", "পাম্প", "ইঞ্জিন", "মোটর",
}


def is_product_stock_question(message: str) -> bool:
    """Identify availability questions so manufacturer pages cannot answer them."""
    text = _normalise(message)
    has_stock_signal = any(marker in text for marker in _STOCK_MARKERS)
    if not has_stock_signal:
        return False
    stock_text = re.sub(r"(\d+)\s*[- ]?\s*hp\b", r"\1hp", str(message or "").lower())
    words = set(re.findall(r"[a-z0-9]+", stock_text))
    has_model_id = any(word in _KNOWN_STOCK_BRANDS or re.fullmatch(r"\d+hp", word) for word in words)
    has_product_subject = any(term in text for term in _GENERAL_PRODUCT_TERMS)
    return has_model_id or has_product_subject


def product_stock_identifiers(message: str) -> set[str]:
    """Extract every meaningful brand/model token needed for an exact catalogue match."""
    raw = str(message or "").lower()
    raw = re.sub(r"(\d+)\s*[- ]?\s*hp\b", r"\1hp", raw)
    words = set(re.findall(r"[a-z0-9]+", raw))
    identifiers = {
        word for word in words
        if len(word) >= 3 and word not in _STOCK_FILLERS and word not in _GENERAL_PRODUCT_TERMS
    }
    identifiers.update(word for word in words if word in _KNOWN_STOCK_BRANDS)
    identifiers.update(word for word in words if re.fullmatch(r"\d+hp", word))
    return identifiers


def match_live_product_record(message: str, products) :
    """Return a unique active catalogue item whose identity contains every identifier."""
    identifiers = product_stock_identifiers(message)
    if not identifiers:
        return None
    matches = []
    for product in products or []:
        if not getattr(product, "is_active", True):
            continue
        identity = " ".join(str(getattr(product, field, "") or "") for field in ("name", "brand", "model_no"))
        compact_identity = re.sub(r"[^a-z0-9]+", "", identity.lower())
        if all(re.sub(r"[^a-z0-9]+", "", token.lower()) in compact_identity for token in identifiers):
            matches.append(product)
    return matches[0] if len(matches) == 1 else None


def answer_product_stock_question(message: str, language: str, product=None) -> str:
    """Answer stock only from one exact, active Sotota catalogue record."""
    lang = (language or "en").lower()
    bn, banglish = lang == "bn", lang == "banglish"
    status = str(getattr(product, "stock_status", "unknown") or "unknown").lower() if product else "unknown"
    if status not in {"in_stock", "limited_stock", "prebook_only"}:
        status = "unknown"
    if bn:
        messages = {
            "in_stock": "সততা মেশিনারিজের লাইভ ক্যাটালগে মিলে যাওয়া পণ্যটি বর্তমানে স্টকে আছে বলে দেখানো হয়েছে। আসার বা অর্ডার দেওয়ার আগে +880 1921-515615 নম্বরে ফোন/WhatsApp করে আবার নিশ্চিত করুন।",
            "limited_stock": "সততা মেশিনারিজের লাইভ ক্যাটালগে মিলে যাওয়া পণ্যটি সীমিত স্টক হিসেবে দেখানো হয়েছে। অর্ডার বা আসার আগে +880 1921-515615 নম্বরে ফোন/WhatsApp করে নিশ্চিত করুন।",
            "prebook_only": "সততা মেশিনারিজের লাইভ ক্যাটালগে মিলে যাওয়া পণ্যটি প্রি-বুক/প্রি-অর্ডার হিসেবে দেখানো হয়েছে; তাৎক্ষণিক স্টক নিশ্চিত নয়। মডেল ও প্রক্রিয়া জানতে +880 1921-515615 নম্বরে যোগাযোগ করুন।",
            "unknown": "দুঃখিত, এই নির্দিষ্ট মডেলের বর্তমান স্টক আমি নিশ্চিত করতে পারছি না। প্রস্তুতকারক বা ডিস্ট্রিবিউটরের ওয়েবসাইট সততা মেশিনারিজের স্টক প্রমাণ করে না। নিশ্চিত হতে +880 1921-515615 নম্বরে ফোন/WhatsApp করুন অথবা Send Query দিন।",
        }
        return messages[status]
    if banglish:
        messages = {
            "in_stock": "Sotota Machineries-er live catalogue-e matching product-ti currently in stock dekhacche. Shop-e ashar ba order dewar age +880 1921-515615-e call/WhatsApp kore abar confirm korun.",
            "limited_stock": "Sotota Machineries-er live catalogue-e matching product-ti limited stock dekhacche. Order ba shop-e ashar age +880 1921-515615-e call/WhatsApp kore confirm korun.",
            "prebook_only": "Sotota Machineries-er live catalogue-e matching product-ti pre-book/pre-order hisebe dekhacche; immediate stock confirm noy. Model o process jante +880 1921-515615-e jogajog korun.",
            "unknown": "Dukhito, ei exact model-er current stock ami confirm korte parchi na. Manufacturer/distributor website Sotota Machineries-er stock-er proof noy. Confirm korte +880 1921-515615-e call/WhatsApp korun ba Send Query din.",
        }
        return messages[status]
    messages = {
        "in_stock": "The matching item is marked in stock in Sotota Machineries' live catalogue. Please call/WhatsApp +880 1921-515615 to reconfirm before visiting or placing an order.",
        "limited_stock": "The matching item is marked as limited stock in Sotota Machineries' live catalogue. Please call/WhatsApp +880 1921-515615 to reconfirm before ordering or visiting.",
        "prebook_only": "The matching item is marked as pre-book/pre-order in Sotota Machineries' live catalogue; immediate stock is not confirmed. Contact +880 1921-515615 for the model and ordering process.",
        "unknown": "I cannot verify the current stock of that exact model. A manufacturer or distributor website does not prove Sotota Machineries has it in stock. Please call/WhatsApp +880 1921-515615 or use the Send Query form to confirm.",
    }
    return messages[status]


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
