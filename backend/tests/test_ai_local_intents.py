import json
import unittest
from pathlib import Path
from types import SimpleNamespace

from ai_local_intents import (
    answer_known_intent, rank_faq_items, detect_customer_language,
    is_product_stock_question, product_stock_identifiers, match_live_product_record,
    answer_product_stock_question,
)

SEED = Path(__file__).resolve().parents[1] / "data" / "ai_knowledge_seed.json"


class DeterministicIntentTests(unittest.TestCase):
    def test_category_overview_lists_broad_groups_without_stock_claim(self):
        answer = answer_known_intent(
            "What types of machinery and agricultural products can I find at your shop? Explain the different categories.", "en"
        )
        self.assertIn("diesel engines", answer.lower())
        self.assertIn("pumps", answer.lower())
        self.assertIn("not a promise", answer.lower())

    def test_irrigation_question_asks_for_source_and_power(self):
        answer = answer_known_intent(
            "I have 3 bighas of agricultural land and need a water pump for irrigation. Which type of pump would you recommend?", "en"
        )
        self.assertIn("water source", answer.lower())
        self.assertIn("single-phase", answer.lower())
        self.assertIn("total head", answer.lower())

    def test_diesel_horsepower_explanation_does_not_select_unverified_model(self):
        answer = answer_known_intent(
            "I need a diesel engine for agricultural irrigation. Explain what horsepower means and help me select a suitable engine.", "en"
        )
        self.assertIn("mechanical power", answer.lower())
        self.assertIn("RPM", answer)
        self.assertIn("technician", answer.lower())

    def test_pedrollo_preorder_wins_over_contact_word(self):
        answer = answer_known_intent(
            "Do you keep Pedrollo motors in regular stock? Can I pre-order one, and how can I contact your shop?", "en"
        )
        self.assertIn("pre-order only", answer.lower())
        self.assertIn("not regular shelf stock", answer.lower())

    def test_brand_comparison_does_not_make_unsupported_rankings(self):
        answer = answer_known_intent(
            "Can you explain the differences between RFL, Gazi, ACI, LEO, ORIX, JD and CBM water pumps? Which factors should I compare?", "en"
        )
        self.assertIn("can't fairly rank", answer.lower())
        self.assertIn("total head", answer.lower())
        self.assertIn("do not confirm sotota stock", answer.lower())

    def test_bengali_category_answer_is_supported(self):
        answer = answer_known_intent("মেসার্স সততা মেশিনারিজে কী কী ধরনের পণ্য পাওয়া যায়?", "bn")
        self.assertIn("ডিজেল ইঞ্জিন", answer)
        self.assertIn("বর্তমান স্টক", answer)


class FaqRankingTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        payload = json.loads(SEED.read_text(encoding="utf-8"))
        cls.qas = [SimpleNamespace(**item) for item in payload["knowledge_qas"]]

    def test_long_irrigation_question_matches_irrigation_faq(self):
        query = "I have 3 bighas of agricultural land and need a water pump for irrigation. Which type would you recommend? Ask me questions."
        ranked = rank_faq_items(query, self.qas, "en")
        self.assertTrue(ranked)
        self.assertIn("irrigation pump", ranked[0][3].lower())

    def test_diesel_engine_question_matches_engine_faq(self):
        query = "I need a diesel engine for agricultural irrigation. Explain horsepower and help me select a suitable engine."
        ranked = rank_faq_items(query, self.qas, "en")
        self.assertTrue(ranked)
        self.assertIn("diesel", ranked[0][3].lower())


class LanguageAndCustomerExperienceTests(unittest.TestCase):
    def test_bengali_is_detected_even_when_browser_requests_english(self):
        message = "আমি ৫ বিঘা জমিতে সেচ দেওয়ার জন্য একটি পানির পাম্প চাই।"
        self.assertEqual(detect_customer_language(message, "en"), "bn")

    def test_banglish_is_detected_even_when_browser_requests_english(self):
        message = "Amar ekta diesel engine dorkar. 7 HP nibo naki 10 HP nibo? Amar kajer jonno konta valo hobe?"
        self.assertEqual(detect_customer_language(message, "en"), "banglish")

    def test_banglish_diesel_answer_compares_hp_without_recommending_blindly(self):
        message = "Amar ekta diesel engine dorkar. 7 HP nibo naki 10 HP nibo? Amar kajer jonno konta valo hobe?"
        language = detect_customer_language(message, "en")
        answer = answer_known_intent(message, language)
        self.assertIn("7 HP-er rated output", answer)
        self.assertIn("10 HP", answer)
        self.assertIn("technician", answer.lower())

    def test_diesel_hp_range_explanation_compares_5_7_10_12_hp(self):
        message = "Explain the difference between 5 HP, 7 HP, 10 HP and 12 HP diesel engines."
        answer = answer_known_intent(message, "en")
        self.assertIn("5 HP, 7 HP, 10 HP and 12 HP", answer)
        self.assertIn("highest of these four", answer)
        self.assertIn("nameplate", answer)

    def test_beginner_pump_guide_is_stepwise(self):
        message = "I am a new customer and do not understand agricultural machinery. Guide me step by step on choosing a water pump."
        answer = answer_known_intent(message, "en")
        self.assertIn("step-by-step", answer.lower())
        self.assertIn("Water source", answer)
        self.assertIn("single-phase", answer)
        self.assertIn("verified pump curve", answer)

    def test_full_business_details_include_email_and_friday_closure(self):
        message = "Tell me your shop address, phone number, WhatsApp, email, opening hours and weekly closing day."
        answer = answer_known_intent(message, "en")
        self.assertIn("info.sototamachineries@gmail.com", answer)
        self.assertIn("+880 1921-515615", answer)
        self.assertIn("Friday closed", answer)
        self.assertIn("10:00 AM–10:00 PM", answer)


class ProductStockSafetyTests(unittest.TestCase):
    def setUp(self):
        self.question = "Do you currently have an ORIX 3HP water pump available in your shop? Can I order it today?"

    def test_specific_stock_question_is_detected(self):
        self.assertTrue(is_product_stock_question(self.question))
        self.assertEqual(product_stock_identifiers(self.question), {"orix", "3hp"})

    def test_generic_pump_stock_question_is_intercepted_without_guessing_a_model(self):
        message = "Do you have any water pumps in stock today?"
        self.assertTrue(is_product_stock_question(message))
        self.assertEqual(product_stock_identifiers(message), set())

    def test_unlisted_brand_with_spaced_hp_is_still_intercepted(self):
        message = "Do you have a DAB 3 HP pump available today?"
        self.assertTrue(is_product_stock_question(message))
        self.assertEqual(product_stock_identifiers(message), {"dab", "3hp"})

    def test_exact_live_product_identity_is_required(self):
        exact = SimpleNamespace(
            is_active=True, name="ORIX Water Pump", brand="ORIX", model_no="3 HP", stock_status="unknown"
        )
        wrong_model = SimpleNamespace(
            is_active=True, name="ORIX Water Pump", brand="ORIX", model_no="2 HP", stock_status="in_stock"
        )
        self.assertIs(match_live_product_record(self.question, [exact, wrong_model]), exact)
        self.assertIsNone(match_live_product_record(self.question, [wrong_model]))
        wrong_brand = SimpleNamespace(
            is_active=True, name="DAB Water Pump", brand="DAB", model_no="3 HP", stock_status="in_stock"
        )
        self.assertIsNone(match_live_product_record(self.question, [wrong_brand]))

    def test_unknown_stock_never_uses_manufacturer_reference(self):
        answer = answer_product_stock_question(self.question, "en", None)
        self.assertIn("cannot verify the current stock", answer.lower())
        self.assertIn("does not prove", answer.lower())
        self.assertNotIn("Pedrollo", answer)
        self.assertNotIn("pnlholdings", answer.lower())
        self.assertNotIn("Reference:", answer)

    def test_explicit_live_stock_status_is_required_to_claim_stock(self):
        record = SimpleNamespace(stock_status="in_stock")
        answer = answer_product_stock_question(self.question, "en", record)
        self.assertIn("marked in stock", answer.lower())
        limited = answer_product_stock_question(
            self.question, "en", SimpleNamespace(stock_status="limited_stock")
        )
        self.assertIn("limited stock", limited.lower())
        invalid_status = answer_product_stock_question(
            self.question, "en", SimpleNamespace(stock_status="out_of_stock")
        )
        self.assertIn("cannot verify", invalid_status.lower())

    def test_stock_answer_matches_bengali_and_banglish_language(self):
        bn = answer_product_stock_question(self.question, "bn", None)
        banglish = answer_product_stock_question(self.question, "banglish", None)
        self.assertIn("বর্তমান স্টক", bn)
        self.assertIn("current stock", banglish.lower())

    def test_exact_bengali_irrigation_question_receives_bengali_stepwise_help(self):
        message = "আমি ৫ বিঘা জমিতে সেচ দেওয়ার জন্য একটি পানির পাম্প কিনতে চাই। কোন ধরনের পাম্প আমার জন্য উপযুক্ত হবে? আমাকে কী কী তথ্য দিতে হবে?"
        language = detect_customer_language(message, "en")
        answer = answer_known_intent(message, language)
        self.assertEqual(language, "bn")
        self.assertIn("ধাপে ধাপে", answer)
        self.assertIn("পানির উৎস", answer)
        self.assertIn("সিঙ্গেল-ফেজ", answer)

    def test_banglish_business_card_is_transliterated(self):
        message = "Amar apnader shop-er address, phone, WhatsApp, email ar opening hours jante hobe."
        language = detect_customer_language(message, "en")
        answer = answer_known_intent(message, language)
        self.assertEqual(language, "banglish")
        self.assertIn("Phone/WhatsApp", answer)
        self.assertIn("Email", answer)
        self.assertIn("Friday weekly closed", answer)


class AssistantIdentityTests(unittest.TestCase):
    def test_english_identity_question_returns_virtual_assistant_intro(self):
        from ai_local_intents import answer_assistant_identity

        message = "hello who are you"
        language = detect_customer_language(message, "en")
        answer = answer_assistant_identity(message, language)
        self.assertIn("virtual AI assistant", answer)
        self.assertIn("M/s Sotota Machineries", answer)
        self.assertIn("not a human staff member", answer)
        self.assertIn("+880 1921-515615", answer)

    def test_english_capabilities_question_is_answered_locally(self):
        from ai_local_intents import answer_assistant_identity

        answer = answer_assistant_identity("What can you do?", "en")
        self.assertIn("water pumps", answer.lower())
        self.assertIn("delivery", answer.lower())
        self.assertIn("Banglish", answer)

    def test_bengali_identity_question_is_detected_and_answered_in_bengali(self):
        from ai_local_intents import answer_assistant_identity

        message = "আপনি কে?"
        language = detect_customer_language(message, "en")
        answer = answer_assistant_identity(message, language)
        self.assertEqual(language, "bn")
        self.assertIn("ভার্চুয়াল AI সহকারী", answer)
        self.assertIn("মানুষ কর্মী নই", answer)

    def test_banglish_identity_question_is_detected_and_answered_in_banglish(self):
        from ai_local_intents import answer_assistant_identity

        message = "Tumi ke?"
        language = detect_customer_language(message, "en")
        answer = answer_assistant_identity(message, language)
        self.assertEqual(language, "banglish")
        self.assertIn("virtual AI assistant", answer)
        self.assertIn("human staff noi", answer)

    def test_plain_hello_also_introduces_the_assistant(self):
        from ai_local_intents import answer_assistant_identity

        answer = answer_assistant_identity("Hello", "en")
        self.assertIn("virtual AI assistant", answer)

    def test_are_you_a_real_person_is_answered_transparently(self):
        from ai_local_intents import answer_assistant_identity

        answer = answer_assistant_identity("Are you a real person?", "en")
        self.assertIn("not a human staff member", answer)

    def test_unrelated_questions_do_not_match_identity_intent(self):
        from ai_local_intents import answer_assistant_identity

        self.assertIsNone(answer_assistant_identity("Do you have an ORIX 3HP pump in stock?", "en"))


if __name__ == "__main__":
    unittest.main()
