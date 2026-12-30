import json
import unittest
from pathlib import Path
from types import SimpleNamespace

from ai_local_intents import answer_known_intent, rank_faq_items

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


if __name__ == "__main__":
    unittest.main()
