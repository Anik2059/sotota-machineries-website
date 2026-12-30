import hashlib
import json
import re
import unittest
from pathlib import Path

SEED = Path(__file__).resolve().parents[1] / "data" / "ai_knowledge_seed.json"

class KnowledgeSeedTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.payload = json.loads(SEED.read_text(encoding="utf-8"))

    def test_source_urls_are_unique_and_https(self):
        urls = [item["url"] for item in self.payload["source_links"]]
        self.assertEqual(len(urls), len(set(urls)))
        self.assertTrue(all(url.startswith("https://") for url in urls))

    def test_facebook_links_are_manual_review(self):
        facebook = [x for x in self.payload["source_links"] if "facebook.com" in x["url"]]
        self.assertTrue(facebook)
        self.assertTrue(all(x["fetch_status"] == "manual_review_required" for x in facebook))

    def test_external_documents_have_registered_sources(self):
        urls = {x["url"] for x in self.payload["source_links"]}
        docs = [x for x in self.payload["knowledge_documents"] if x["trust_level"] == "external_reference" and x.get("is_approved")]
        self.assertTrue(docs)
        self.assertTrue(all(x.get("source_url") in urls for x in docs))

    def test_seed_counts_match(self):
        self.assertEqual(self.payload["research_metadata"]["counts"], {
            "source_links": len(self.payload["source_links"]),
            "knowledge_documents": len(self.payload["knowledge_documents"]),
            "knowledge_qas": len(self.payload["knowledge_qas"]),
        })

    def test_faq_questions_are_unique_and_complete(self):
        qas = self.payload["knowledge_qas"]
        normalized = [x["question"].strip().casefold() for x in qas]
        self.assertEqual(len(normalized), len(set(normalized)))
        self.assertTrue(all(x.get("question", "").strip() and x.get("answer", "").strip() for x in qas))

    def test_pedrollo_local_domain_is_not_approved(self):
        docs = [x for x in self.payload["knowledge_documents"] if (x.get("source_url") or "").startswith("https://pedrollo.com.bd/")]
        self.assertTrue(docs)
        self.assertTrue(all(not x.get("is_active") and not x.get("is_approved") for x in docs))

if __name__ == "__main__":
    unittest.main()
