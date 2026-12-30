import os
import unittest
from unittest.mock import patch

from ai_provider_router import (
    contains_personal_disclosure,
    generate_with_fallback,
    redact_personal_data,
    _has_substantive_answer,
)


class PrivacyTests(unittest.TestCase):
    def test_redacts_email_and_phone(self):
        result = redact_personal_data("Call me at +880 1921-515615 or a@example.com")
        self.assertNotIn("a@example.com", result)
        self.assertNotIn("+880 1921-515615", result)
        self.assertIn("[email removed]", result)
        self.assertIn("[phone removed]", result)

    def test_personal_disclosure_detection(self):
        self.assertTrue(contains_personal_disclosure("My phone number is +880 1700 123456"))
        self.assertTrue(contains_personal_disclosure("আমার নাম রহিম"))
        self.assertFalse(contains_personal_disclosure("Which pump is suitable for irrigation?"))

    def test_source_only_reply_is_rejected(self):
        self.assertFalse(_has_substantive_answer("Reference: https://www.facebook.com/SototaMachineries"))
        self.assertFalse(_has_substantive_answer("Sources:\nhttps://example.com"))

    def test_real_short_answer_is_accepted(self):
        self.assertTrue(_has_substantive_answer("Pedrollo is available by pre-order only. Please confirm the model with our shop."))


class FailoverTests(unittest.TestCase):
    @patch.dict(os.environ, {"GROQ_API_KEY": "test-groq", "GROQ_ZDR_CONFIRMED": "false", "GEMINI_API_KEY": "test-gemini"}, clear=False)
    @patch("ai_provider_router.call_gemini", return_value="Gemini test reply")
    def test_groq_skipped_until_zdr_then_gemini_used(self, gemini_call):
        result, provider, failures = generate_with_fallback("system", [{"role": "user", "content": "hello"}], [{"role": "user", "content": "hello"}])
        self.assertEqual(result, "Gemini test reply")
        self.assertEqual(provider, "gemini")
        self.assertIn("privacy_setup_required", [item.get("code") for item in failures])
        gemini_call.assert_called_once()

    @patch.dict(os.environ, {"GROQ_API_KEY": "", "GEMINI_API_KEY": "test-gemini"}, clear=False)
    @patch("ai_provider_router.call_gemini", return_value="Gemini test reply")
    def test_gemini_skipped_for_personal_disclosure(self, gemini_call):
        result, provider, failures = generate_with_fallback(
            "system", [], [{"role": "user", "content": "My phone number is 01700123456"}]
        )
        self.assertIsNone(result)
        self.assertEqual(provider, "local_faq")
        self.assertIn("privacy_sensitive_question_skipped", [item.get("code") for item in failures])
        gemini_call.assert_not_called()

    @patch.dict(os.environ, {"GROQ_API_KEY": "test-groq", "GROQ_ZDR_CONFIRMED": "true", "GEMINI_API_KEY": "test-gemini"}, clear=False)
    @patch("ai_provider_router.call_groq", return_value="Groq test reply")
    @patch("ai_provider_router.call_gemini")
    def test_groq_primary_when_zdr_confirmed(self, gemini_call, groq_call):
        result, provider, failures = generate_with_fallback("system", [{"role": "user", "content": "hello"}], [{"role": "user", "content": "hello"}])
        self.assertEqual(result, "Groq test reply")
        self.assertEqual(provider, "groq")
        groq_call.assert_called_once()
        gemini_call.assert_not_called()

    @patch.dict(os.environ, {"GROQ_API_KEY": "test-groq", "GROQ_ZDR_CONFIRMED": "true", "GEMINI_API_KEY": "test-gemini"}, clear=False)
    @patch("ai_provider_router.call_groq", side_effect=__import__("ai_provider_router").ProviderFailure("groq", 503, "upstream", 45))
    @patch("ai_provider_router.call_gemini", return_value="Gemini failover reply")
    def test_gemini_takes_over_after_groq_failure(self, gemini_call, groq_call):
        result, provider, failures = generate_with_fallback("system", [{"role": "user", "content": "hello"}], [{"role": "user", "content": "hello"}])
        self.assertEqual(result, "Gemini failover reply")
        self.assertEqual(provider, "gemini")
        self.assertEqual(failures[0]["provider"], "groq")


    @patch.dict(os.environ, {"GROQ_API_KEY": "test-groq", "GROQ_ZDR_CONFIRMED": "true", "GEMINI_API_KEY": "test-gemini"}, clear=False)
    @patch("ai_provider_router.call_groq")
    @patch("ai_provider_router.call_gemini")
    def test_personal_disclosure_skips_all_external_providers(self, gemini_call, groq_call):
        result, provider, failures = generate_with_fallback(
            "system", [{"role": "user", "content": "My phone is 01700123456"}],
            [{"role": "user", "content": "My phone is 01700123456"}],
            sensitive_input="My phone is 01700123456",
        )
        self.assertIsNone(result)
        self.assertEqual(provider, "local_faq")
        self.assertEqual(failures[0]["code"], "privacy_sensitive_input_skipped")
        groq_call.assert_not_called()
        gemini_call.assert_not_called()

    @patch.dict(os.environ, {"GROQ_API_KEY": "", "GEMINI_API_KEY": ""}, clear=False)
    def test_no_providers_returns_local_fallback_route(self):
        result, provider, failures = generate_with_fallback("system", [], [])
        self.assertIsNone(result)
        self.assertEqual(provider, "local_faq")


if __name__ == "__main__":
    unittest.main()
