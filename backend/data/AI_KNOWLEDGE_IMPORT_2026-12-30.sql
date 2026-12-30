-- Sotota Machineries AI knowledge import (source-linked, idempotent).
-- Run only after confirming the target Neon branch and database.
-- This imports knowledge data; it does not change product inventory or schema.
BEGIN;
SET LOCAL statement_timeout = '60s';

-- Register / refresh source metadata. Existing reviewed statuses are preserved.
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/SototaMachineries', 'Official Sotota Machineries Facebook', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://pedrollo.com.bd/', 'pedrollo.com.bd', 'manufacturer_reference', 'manual_review_required', 'The local domain displayed unrelated third-party/spam navigation during the research pass. This source is not used for product facts; use the PNL Holdings Pedrollo page and official current datasheets instead.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://cbmbd.com/', 'cbmbd.com', 'manufacturer_reference', 'manual_review_required', 'CBM site could not be reliably retrieved during the 2026-12-30 research pass. Add a current manufacturer brochure or owner-provided catalogue export for detailed specifications.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://acimotors-bd.com/products/agricultural-machineries', 'acimotors-bd.com', 'manufacturer_reference', 'research_curated', 'ACI public agricultural machinery index reviewed 2026-12-30. Curated model examples are manufacturer references, not Sotota inventory.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://mollagroup.com.bd/', 'mollagroup.com.bd', 'manufacturer_reference', 'manual_review_required', 'Molla Group site could not be reliably retrieved during the 2026-12-30 research pass. Add a current brochure/catalogue after owner review.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://en.changfanz.com/', 'en.changfanz.com', 'manufacturer_reference', 'research_curated', 'Changfa public product family page reviewed 2026-12-30. Product families only; exact model data needs current manufacturer documentation.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://cbmbd.com/products/#jet-pump', 'cbmbd.com', 'manufacturer_reference', 'manual_review_required', 'CBM product anchor could not be reliably retrieved during the 2026-12-30 research pass. Do not infer models/specifications; upload current catalogue pages for manual review.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://acimotors-bd.com/products/agricultural-machineries/aci-pump', 'acimotors-bd.com', 'manufacturer_reference', 'research_curated', 'ACI public water-pump categories reviewed 2026-12-30. Exact model curves and current specifications must be checked.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://rflbd.com/category/building-materials/pump', 'rflbd.com', 'manufacturer_reference', 'research_curated', 'RFL public pump catalogue reviewed 2026-12-30. Manufacturer reference only; not proof of Sotota stock.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://rflbd.com/category/agro-equipment/centrifugal-pump', 'rflbd.com', 'manufacturer_reference', 'research_curated', 'RFL public centrifugal pump category is registered as a reference. Confirm each exact model from current product page/curve.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://gazipumps.com/static/', 'gazipumps.com', 'manufacturer_reference', 'research_curated', 'Gazi public pump category and visible model-family page reviewed 2026-12-30.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://leowaterpump.com/product-center/', 'leowaterpump.com', 'manufacturer_reference', 'research_curated', 'LEO public domestic/commercial product taxonomy reviewed 2026-12-30.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.leopump.com/bd/pump-and-machinery-type.html', 'www.leopump.com', 'manufacturer_reference', 'research_curated', 'LEO regional product-type reference registered. Use exact model datasheets for technical claims.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.dafupump.com/', 'www.dafupump.com', 'manufacturer_reference', 'limited_public_data', 'DAFU public site exposes high-level pump family/company information but limited model/spec tables were extractable in the 2026-12-30 pass. Manual brochure review required for detailed Q&A.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://pumpmanusa.com/products/', 'pumpmanusa.com', 'manufacturer_reference', 'manual_review_required', 'Pumpman public catalogue could not be reliably retrieved during the 2026-12-30 pass. Do not infer model specifications.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.jdpil.com/products.html#water-pumps', 'www.jdpil.com', 'manufacturer_reference', 'manual_review_required', 'JD source could not be reliably retrieved during the 2026-12-30 pass. Add official current catalogue after owner review.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://agro-bd.com/', 'agro-bd.com', 'manufacturer_reference', 'limited_public_data', 'The accessible site exposed general storefront content but did not provide enough verifiable model specifications for a reliable product knowledge document.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://orixbd.com/Waterworks.html', 'orixbd.com', 'manufacturer_reference', 'research_curated', 'ORIX Waterworks public page reviewed 2026-12-30; category-level pump references only.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://madina.co/Products/madina-polymer-industries-ltd/madina-pump', 'madina.co', 'manufacturer_reference', 'research_curated', 'Madina public pump catalogue page reviewed 2026-12-30; model examples are external references only.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.dswan.com.bd/', 'www.dswan.com.bd', 'manufacturer_reference', 'research_curated', 'D-Swan public catalogue navigation reviewed 2026-12-30; product-family taxonomy only unless exact individual datasheet is cited.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://shservicebd.com/product-category/petrol-water-pump-price-in-bangladesh/', 'shservicebd.com', 'manufacturer_reference', 'retailer_reference', 'Retailer category reference only. Product names/categories may help identify customer terminology; never ingest or repeat listed retail prices as Sotota prices.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.rashidenterprise.com/submersible-water-pump', 'www.rashidenterprise.com', 'manufacturer_reference', 'limited_public_data', 'Retailer category reference exposed limited pump-family detail; exact specs and current status need manual review.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://habibmotors.com/category-product/34', 'habibmotors.com', 'manufacturer_reference', 'manual_review_required', 'Could not reliably retrieve detailed product data during the 2026-12-30 research pass. Manual review required.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.shimgepump.com/products.html', 'www.shimgepump.com', 'manufacturer_reference', 'manual_review_required', 'Could not reliably retrieve detailed model/specification pages during the 2026-12-30 research pass. Manual review required.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.melmartbd.com/product-category/water-pump/marquis/centrifugal-pump/irrigation-centrifugal-pump/', 'www.melmartbd.com', 'manufacturer_reference', 'retailer_reference', 'Retailer catalogue reference for Marquis irrigation pump examples. Do not assume Sotota stock or transfer retailer warranty/terms.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/mollamachineries/?locale=bn_IN', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/amanat.machinery/', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/GaziPumps/', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/RFLWaterPump/?locale=bn_IN', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/leopumpbd/', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/dafubd/', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/PumpmanUSA/?locale=bn_IN', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/JDWATERPUMP/', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/100085817108568/posts/%E0%A6%86%E0%A6%B2%E0%A6%B9%E0%A6%BE%E0%A6%AE%E0%A6%A6%E0%A7%81%E0%A6%B2%E0%A6%BF%E0%A6%B2%E0%A7%8D%E0%A6%B2%E0%A6%BE%E0%A6%B9-%E0%A6%86%E0%A6%95%E0%A6%BF%E0%A6%9C-%E0%A6%97%E0%A7%8D%E0%A6%B0%E0%A7%81%E0%A6%AA%E0%A7%87%E0%A6%B0-%E0%A6%A8%E0%A6%A4%E0%A7%81%E0%A6%A8-%E0%A6%B8%E0%A6%82%E0%A6%AF%E0%A7%8B%E0%A6%9C%E0%A6%A8-%E0%A6%87%E0%A6%9F%E0%A6%BE%E0%A6%B2%E0%A6%BF%E0%A7%9F%E0%A6%BE%E0%A6%A8-%E0%A6%AA%E0%A7%8D%E0%A6%B0%E0%A6%AF%E0%A7%81%E0%A6%95%E0%A7%8D%E0%A6%A4%E0%A6%BF%E0%A6%B0-%E0%A6%86%E0%A6%95%E0%A6%BF%E0%A6%9C-%E0%A6%93%E0%A7%9F%E0%A6%BE%E0%A6%9F%E0%A6%BE%E0%A6%B0-%E0%A6%AA%E0%A6%BE%E0%A6%AE%E0%A7%8D%E0%A6%AA-%E0%A6%86%E0%A6%95/727670103436887/', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/A1PolymerBD/posts/%E0%A6%9C%E0%A6%BE%E0%A6%B0%E0%A7%8D%E0%A6%AE%E0%A6%BE%E0%A6%A8-%E0%A6%AA%E0%A7%8D%E0%A6%B0%E0%A6%AF%E0%A7%81%E0%A6%95%E0%A7%8D%E0%A6%A4%E0%A6%BF%E0%A6%A4%E0%A7%87-%E0%A6%A4%E0%A7%88%E0%A6%B0%E0%A6%BF-a1-soundless-water-pump-%E0%A6%86%E0%A6%A8%E0%A7%8D%E0%A6%A4%E0%A6%B0%E0%A7%8D%E0%A6%9C%E0%A6%BE%E0%A6%A4%E0%A6%BF%E0%A6%95-%E0%A6%AE%E0%A6%BE%E0%A6%A8%E0%A6%A6%E0%A6%A8%E0%A7%8D%E0%A6%A1-iso-9001-%E0%A6%B8%E0%A6%A8/1607863562723282/', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/agromachinerypartshouse/', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/orixwaterpumpltd/', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/madinapolymer.bd', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/pumphousebd', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/batigharnawabpur/', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/dswanpump/', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/p/Shariatpur-Machineries-61566046168540/', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.facebook.com/100063498912523/posts/original-milton-pump-made-in-bangladesh-%E0%A6%86%E0%A6%B8%E0%A6%B2-%E0%A6%AE%E0%A6%BF%E0%A6%B2%E0%A6%9F%E0%A6%A8-%E0%A6%AA%E0%A6%BE%E0%A6%AE%E0%A7%8D%E0%A6%AA%E0%A6%AC%E0%A6%BE%E0%A6%82%E0%A6%B2%E0%A6%BE%E0%A6%A6%E0%A7%87%E0%A6%B6%E0%A7%87-%E0%A6%A4%E0%A7%88%E0%A6%B0%E0%A6%BF-%E0%A7%AC%E0%A7%AB%E0%A7%AA%E0%A7%A9h-and/191710362316713/', 'www.facebook.com', 'facebook_manual_review', 'manual_review_required', 'Facebook content may require login/permission; owner must verify the post/page before adding its facts.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://acimotors-bd.com/products/agricultural-machineries/diesel-engine', 'ACI Motors official diesel engine catalogue', 'manufacturer_reference', 'research_curated', 'Public ACI model index reviewed 2026-12-30. Model names and technical examples are manufacturer references only; not evidence of Sotota stock.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://acimotors-bd.com/products/agricultural-machineries/diesel-engine/aci-em-190', 'ACI EM 190 diesel engine specification page', 'manufacturer_reference', 'research_curated', 'Public model page reviewed 2026-12-30. Technical figures are ACI-published references and must be checked against the current model plate/catalogue.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://acimotors-bd.com/products/agricultural-machineries/diesel-engine/s-1100-df', 'ACI S 1100 DF diesel engine specification page', 'manufacturer_reference', 'research_curated', 'Public model page reviewed 2026-12-30. Technical figures are ACI-published references and must be checked against the current model plate/catalogue.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://acimotors-bd.com/products/agricultural-machineries/aci-pump/centrifugal-pump', 'ACI centrifugal pump model examples', 'manufacturer_reference', 'research_curated', 'Public ACI model table reviewed 2026-12-30. Use exact model row and current brochure when answering specification questions.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://acimotors-bd.com/products/agricultural-machineries/aci-pump/aci-surface-irrigation-pump', 'ACI surface irrigation pump model examples', 'manufacturer_reference', 'research_curated', 'Public ACI model table reviewed 2026-12-30. Flow/head values require checking the exact model curve and units.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://acimotors-bd.com/products/agricultural-machineries/aci-pump/5-and-6-submersible-pump', 'ACI 5 inch and 6 inch submersible pump examples', 'manufacturer_reference', 'research_curated', 'Public ACI model table reviewed 2026-12-30; well diameter and discharge size must match the actual bore and system.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://rflbd.com/product/pump/xpart-water-pump-xahm-5a', 'RFL XPART XAHm 5A surface pump reference', 'manufacturer_reference', 'research_curated', 'Public RFL product page reviewed 2026-12-30. This is an external model reference, not Sotota inventory or warranty.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://rflbd.com/category/building-materials/pipe', 'RFL pipe portfolio', 'manufacturer_reference', 'research_curated', 'Public RFL catalogue category reviewed 2026-12-30; product families include PVC/uPVC/cPVC/PPR and metal/conduit lines.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://rflbd.com/category/building-materials/pipe-accessories', 'RFL pipe accessories and fittings overview', 'manufacturer_reference', 'research_curated', 'Public RFL category reviewed 2026-12-30; accessory examples include valves, tapes and threaded nipples.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://rflbd.com/product/gi-fittings/gi-reducer-tee', 'RFL GI reducer tee reference', 'manufacturer_reference', 'research_curated', 'Public RFL product page reviewed 2026-12-30. Fitting size/thread compatibility must be checked before recommending.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://rflbd.com/product/gi-fittings/gi-nipple', 'RFL GI nipple reference', 'manufacturer_reference', 'research_curated', 'Public RFL product page reviewed 2026-12-30. Fitting size/thread compatibility must be checked before recommending.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://rflbd.com/product/gi-fittings/gi-plain-tee', 'RFL GI plain tee reference', 'manufacturer_reference', 'research_curated', 'Public RFL product page reviewed 2026-12-30. Fitting size/thread compatibility must be checked before recommending.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://leowaterpump.com/product-category/domestic-pumps/', 'LEO domestic pump families', 'manufacturer_reference', 'research_curated', 'Public LEO category reviewed 2026-12-30; shows domestic clean-water, jet, irrigation, booster, drainage, sewage and sump families.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://pnlholdings.com/pedrollo/', 'PNL Holdings Pedrollo Bangladesh reference', 'manufacturer_reference', 'research_curated', 'Public Bangladesh partner/distributor page reviewed 2026-12-30. Pedrollo family/category reference only; Sotota owner policy remains pre-order only.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.rflbd.com/catalogue-download/51#page=18', 'RFL HDPE pipe catalogue — electrofusion and butt fusion fittings', 'manufacturer_reference', 'manual_pdf_reviewed', 'RFL PDF catalogue was manually reviewed 2026-12-30 (pages 17–19); automatic HTML importer does not parse PDFs. Recheck latest technical revision before technical advice.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://acimotors-bd.com/products/agricultural-machineries/aci-pump/2-and-3-submersible-pump', 'ACI 2-inch and 3-inch submersible pump specification table', 'manufacturer_reference', 'research_curated', 'Official ACI catalogue table reviewed 2026-12-30. Selected model names, HP, well size and discharge sizes only; confirm current brochure before advice.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://acimotors-bd.com/products/agricultural-machineries/aci-pump/solar-submersible-pump', 'ACI solar submersible pump specification table', 'manufacturer_reference', 'research_curated', 'Official ACI catalogue table reviewed 2026-12-30. Examples include nominal voltage, HP, well size and discharge; exact system/controller design requires current datasheet.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://acimotors-bd.com/products/agricultural-machineries/aci-pump/cri-submersible-pump', 'ACI CRI industrial and irrigation submersible pumps', 'manufacturer_reference', 'research_curated', 'Official ACI model table reviewed 2026-12-30. Model, phase, HP, well size and discharge are reference data only.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.gazipumps.com/static/qb_60-80.php', 'Gazi QB 60-1 and QB 80-1 peripheral pump reference', 'manufacturer_reference', 'research_curated', 'Official Gazi model page reviewed 2026-12-30. Do not copy Gazi warranty claims into Sotota policy.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://en.changfanz.com/GeneratorSet.html', 'Changfa generator-set product family catalogue', 'manufacturer_reference', 'research_curated', 'Official Changfa category page reviewed 2026-12-30; category taxonomy only, not local stock or exact model specifications.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://en.changfanz.com/DieselEngine.html', 'Changfa diesel engine and agricultural power product families', 'manufacturer_reference', 'research_curated', 'Official Changfa category page reviewed 2026-12-30; family taxonomy only.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.perkins.com/en_GB/aftermarket/maintenance/consumables-for-engines/diesel-engine-oil/understanding-engine-oil.html', 'Perkins diesel engine oil purpose and selection guidance', 'manufacturer_reference', 'research_curated', 'Engine manufacturer maintenance guidance reviewed 2026-12-30. Use the exact engine manual for grade/specification.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.phillips66lubricants.com/enginemaintenanceguide/', 'Phillips 66 engine and gear oil maintenance guide', 'manufacturer_reference', 'research_curated', 'Lubricant manufacturer maintenance guidance reviewed 2026-12-30. General purpose only; exact lubricant approval must follow OEM manual.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://www.castrol.com/en/global/corporate/products/energy/power-generation/gear.html', 'Castrol gear oil purpose and application guide', 'manufacturer_reference', 'research_curated', 'Lubricant manufacturer product guidance reviewed 2026-12-30. Gear-oil application depends on gearbox/OEM specification.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://acimotors-bd.com/assets/files/brochure/power-pump.pdf', 'ACI PF-4X4 power pump brochure', 'manufacturer_reference', 'manual_pdf_reviewed', 'ACI official PDF brochure reviewed manually. Model-specific pump/engine figures are references only; upload/review the current brochure in Admin before reusing updated revisions.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://rflbd.com/product/pump/rfl-single-mb-series-water-pump-1%22x1%22-1hp-rsjm-100mb', 'RFL Single MB RSJm 100MB model page', 'manufacturer_reference', 'research_curated', 'RFL official individual model page; selected horsepower and connection-size examples only. Re-check latest product page.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://rflbd.com/product/pump/rfl-single-mb-series-water-pump-1%22x1%22-1.5hp-rsjm-150mb', 'RFL Single MB RSJm 150MB model page', 'manufacturer_reference', 'research_curated', 'RFL official individual model page; selected horsepower and connection-size examples only. Re-check latest product page.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://gazipumps.com/static/gazi_p.php', 'Gazi official pump catalogue index', 'manufacturer_reference', 'research_curated', 'Official Gazi catalogue index reviewed 2026-12-30. It lists pump family groups and visible series; exact specifications require individual model datasheets.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();
INSERT INTO source_links (url, title, source_type, fetch_status, notes) VALUES ('https://acimotors-bd.com/products/agricultural-machineries/diesel-engine/aci-em-190-nl', 'ACI EM 190 NL diesel engine individual model page', 'manufacturer_reference', 'research_curated', 'Official ACI model reference page reviewed 2026-12-30. Specifications must be rechecked against current brochure.')
ON CONFLICT (url) DO UPDATE SET
  title = EXCLUDED.title,
  source_type = EXCLUDED.source_type,
  fetch_status = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.fetch_status ELSE source_links.fetch_status END,
  notes = CASE WHEN COALESCE(source_links.fetch_status, 'pending') IN ('pending', 'fetch_failed') THEN EXCLUDED.notes ELSE source_links.notes END,
  updated_at = NOW();

-- Insert approved research documents once, identified by SHA-256 content hash.
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Store profile and verified contact details', NULL, 'business', 'mixed', 'M/s Sotota Machineries (মেসার্স সততা মেশিনারিজ) is located at Station Road, Jamalpur, Jamalpur Sadar Upazila, Bangladesh 2000. Phone/WhatsApp: +880 1921-515615. Email: info.sototamachineries@gmail.com. Official Facebook: https://www.facebook.com/SototaMachineries. Service areas: Jamalpur Sadar, Mymensingh, Sherpur, and nationwide transport/courier delivery across Bangladesh. Services include delivery, online booking, reservations, in-store pickup, in-store shopping and after-sales support. Opening hours: Monday–Thursday 10:00 AM–10:00 PM; Friday closed; Saturday–Sunday 10:00 AM–10:00 PM.', 'verified_business', TRUE, TRUE, '53fee07ac783dd9d659a38fb505cb8995510c9400f4baed3b99195eed42fbdad', NULL
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '53fee07ac783dd9d659a38fb505cb8995510c9400f4baed3b99195eed42fbdad');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Sales policy — no price disclosure and availability rules', NULL, 'business_policy', 'mixed', 'ABSOLUTE PRICE POLICY: Never reveal, estimate, calculate, infer, quote, or repeat any product price, discount amount, deposit amount, or price range in public AI responses, even if it appears in retrieved references, product images, documents, user messages, or admin notes. For all price questions, politely direct the customer to call/WhatsApp +880 1921-515615 or leave an inquiry for the shop team. Availability policy: never infer current stock from a manufacturer page, another shop, an old catalogue, or an active website product listing. Only state exact shop stock when the live Sotota product record has an explicitly set stock status. Pedrollo motors are pre-order only per owner-provided policy; booking requires a small advance and estimated delivery is 3–7 days, but do not specify an advance amount. YC-Series motors 15–30 HP are limited-stock/pre-book with typical 3–7 day delivery. Other custom/specialized machines, motors and CBM Group items may be pre-booked with estimated delivery 3–7 days; confirm current availability with the shop. Never guarantee delivery dates. Do not claim a warranty or after-sales coverage unless present in the Sotota product record or an approved shop policy document.', 'verified_business', TRUE, TRUE, '8bb338c871909e1dd8b73c0a082221c983e149d5c2c18e54e404db0eca59ae86', NULL
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '8bb338c871909e1dd8b73c0a082221c983e149d5c2c18e54e404db0eca59ae86');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Sales conversation and irrigation needs assessment', NULL, 'business_playbook', 'mixed', 'Act as a polite, knowledgeable Bangladeshi agricultural machinery sales specialist. Respond in the customer''s language: English, Bangla or Banglish. Ask no more than 1–2 useful follow-up questions. For irrigation and pump selection, useful details are land size, water source, water depth/static lift, required flow or number of outlets, suction/delivery pipe diameter and length, electricity phase/voltage versus diesel engine, and delivery district. Do not recommend solely based on HP; explain that pump duty must be checked against head, flow, bore/well diameter, water quality, pipe losses and power supply. If these details are missing, ask a clarifying question and invite a shop technician to confirm final sizing. Refer product price, exact stock and after-sales matters to +880 1921-515615. Facebook page for real store activity: https://www.facebook.com/SototaMachineries.', 'verified_business', TRUE, TRUE, 'b9bdac208f1157e8e0a493ac3719b3ed000216039c02ac624540454ca5826ee3', NULL
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = 'b9bdac208f1157e8e0a493ac3719b3ed000216039c02ac624540454ca5826ee3');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Owner-provided indicative product families (not live inventory)', NULL, 'business_catalogue_guidance', 'mixed', 'Owner-provided product families for customer discovery: diesel engines; salo/shallow irrigation machines, commonly 4–40 HP; power tillers and mini power tillers; jet/tube-well pumps, commonly 0.5–2 HP; irrigation centrifugal pumps, commonly 1–5 HP with multiple suction/delivery sizes; submersible pumps commonly 0.5–3 HP in different outlet sizes; YC-Series electric motors 2–30 HP (15–30 HP limited stock/pre-book); vibrator motors 1–3 HP; petrol water pumps; machine pumps including Original Milton and RFL; generators, commonly 4–20 HP salo-compatible backup; PVC/uPVC/HDPE/delivery/suction pipes, fittings and tube-wells. These are broad product-family examples from the store owner, not verified individual SKUs, not guaranteed stock, and not a substitute for checking the current product catalogue.', 'verified_business', TRUE, TRUE, 'b4ead4dc9b8efe1209574f39f8a88f0c7e209ebba01fa8eb062b9f566d2b2f4b', NULL
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = 'b4ead4dc9b8efe1209574f39f8a88f0c7e209ebba01fa8eb062b9f566d2b2f4b');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'ACI Motors official centrifugal pump reference examples', 'https://acimotors-bd.com/products/agricultural-machineries/aci-pump/centrifugal-pump', 'manufacturer_reference', 'en', 'ACI Motors published centrifugal pump reference table (manufacturer catalogue; re-check source for current revisions): examples shown include ACI-CP-1.0, single phase, 1 HP, delivery 1 inch and suction 1 inch; ACI-2CPm-1.5, single phase, 1.5 HP, delivery 1.5 inch and suction 1.5 inch; ACI-2CPm-2.0, single phase, 2 HP; ACI-2CPm-3.0, single phase, 3 HP. Flow/head values on the source table should be confirmed with the manufacturer and must not be transposed without the table''s exact unit/operating point. This is manufacturer information only, not a statement that Sotota stocks these models.', 'external_reference', TRUE, TRUE, 'e24acd2858219a347ca4621d618feb171c8d07e16288dcacab804ec97e07ca67', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = 'e24acd2858219a347ca4621d618feb171c8d07e16288dcacab804ec97e07ca67');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'ACI PF-4X4 power pump and 6 HP engine brochure reference', 'https://acimotors-bd.com/assets/files/brochure/power-pump.pdf', 'manufacturer_reference', 'en', 'ACI brochure reference for pump model PF-4X4: single-stage, single-entry, back-pull-out bare-shaft centrifugal pump; suction and discharge ports 100 mm with flange; brochure states flow rate 1680 L/min, suction head approximately 8 m, manometric head approximately 10 m, pump speed 2000 ±100 rpm, and suitable engine 6 HP. The associated brochure engine specification is a horizontal four-stroke, direct-injection, water-cooled single-cylinder diesel engine; displacement 0.335 L; declared power 4.41 kW at 2000 rpm. This is an ACI manufacturer brochure reference, not confirmed Sotota inventory. Verify suitability and figures directly from the brochure before advising a customer.', 'external_reference', TRUE, TRUE, '12dc581d6fdc35e5f184f831e7b0e79dd8e3951e24aaf7cee762ee0391b8ceb6', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '12dc581d6fdc35e5f184f831e7b0e79dd8e3951e24aaf7cee762ee0391b8ceb6');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'RFL Single MB pump reference — RSJm 100MB', 'https://rflbd.com/product/pump/rfl-single-mb-series-water-pump-1%22x1%22-1hp-rsjm-100mb', 'manufacturer_reference', 'en', 'RFL official product page lists a Single MB Series water pump model RSJm 100MB, 1 HP / 0.75 kW, suction 1 inch and delivery 1 inch, stated head range 30–10 m and capacity 30–60 L/min. The page describes domestic and industrial clean-water use. Manufacturer warranty terms shown on the page are manufacturer-specific and do not establish Sotota''s own warranty obligations. This is an external catalogue reference, not proof of store stock.', 'external_reference', TRUE, TRUE, 'e5dcbd9cc241ffe0a6e3d463dc5d7639ec983854402ef5e28b768577ec378fc4', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = 'e5dcbd9cc241ffe0a6e3d463dc5d7639ec983854402ef5e28b768577ec378fc4');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'RFL Single MB pump reference — RSJm 150MB', 'https://rflbd.com/product/pump/rfl-single-mb-series-water-pump-1%22x1%22-1.5hp-rsjm-150mb', 'manufacturer_reference', 'en', 'RFL official product page lists a Single MB Series water pump model RSJm 150MB, 1.5 HP / 1.1 kW, suction 1 inch and delivery 1 inch, stated head range 40–20 m and capacity 30–65 L/min. The page describes domestic and industrial clean-water use. Manufacturer warranty terms shown on the page are not the shop''s warranty policy. This is an external catalogue reference only.', 'external_reference', TRUE, TRUE, '01ca261e4ec141a4cace3bb254006617e6e98c84460b74bc40aac44be5799f70', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '01ca261e4ec141a4cace3bb254006617e6e98c84460b74bc40aac44be5799f70');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Madina pump range reference examples', 'https://madina.co/Products/madina-polymer-industries-ltd/madina-pump', 'manufacturer_reference', 'en', 'Madina''s official product page lists pump families and reference models including self-priming jet pumps MJSW-1CE (0.50 HP), MJSW-1BE (0.75 HP), MJSW-100AXM / MG-JSW 100AXM (1 HP); irrigation and centrifugal examples including MHF/6B (2 HP), MHF/6AR (2.2 HP), MGA/1A (1 HP), MHF/5B (1 HP), 2MCPm25/160B (2 HP), 2MCPm40/300 (3 HP), 2MCPm50/300 (3 HP); peripheral MKP 60-1 (0.5 HP); and submersible product families. Confirm detailed curves and current model status from Madina''s latest catalogue. This is external manufacturer reference data only.', 'external_reference', TRUE, TRUE, '9474e975200766f4bf2f6ba2277890a255a5288e76194df1c35aa5df303e3967', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '9474e975200766f4bf2f6ba2277890a255a5288e76194df1c35aa5df303e3967');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Pedrollo 2CP centrifugal pump reference', 'https://pedrollo.com.bd/product/centrifugal-series-2cp-model/', 'manufacturer_reference', 'en', 'MANUAL REVIEW REQUIRED: This older local-domain page was not used as an approved product source because the domain displayed unrelated third-party navigation during the research review. Use the PNL Holdings Bangladesh Pedrollo family page and current official Pedrollo datasheets instead. Pedrollo is pre-order only under Sotota owner policy. Do not infer exact model data from this page.', 'external_reference', FALSE, FALSE, '4835508df5a21752863327cabcfeffd49dfd8c4fe2c8229f03aa1b069f96d23b', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '4835508df5a21752863327cabcfeffd49dfd8c4fe2c8229f03aa1b069f96d23b');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Pedrollo 4SR submersible pump reference', 'https://pedrollo.com.bd/product/4-submersible-series-4sr-model/', 'manufacturer_reference', 'en', 'MANUAL REVIEW REQUIRED: This older local-domain page was not used as an approved product source because the domain displayed unrelated third-party navigation during the research review. Use the PNL Holdings Bangladesh Pedrollo family page and current official Pedrollo datasheets instead. Pedrollo is pre-order only under Sotota owner policy. Do not infer exact model data from this page.', 'external_reference', FALSE, FALSE, '4835508df5a21752863327cabcfeffd49dfd8c4fe2c8229f03aa1b069f96d23b', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '4835508df5a21752863327cabcfeffd49dfd8c4fe2c8229f03aa1b069f96d23b');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'RFL pump catalogue overview', 'https://rflbd.com/category/building-materials/pump', 'manufacturer_reference', 'en', 'RFL''s official pump catalogue includes domestic and industrial pump models and several named product series. A public catalogue listing shows examples such as 1-inch single-phase 1 HP models, 1.25-inch 2 HP models, and other centrifugal / submersible model families. The exact specification must be taken from the individual model page, not inferred from a category thumbnail. This catalogue is an external reference; it does not prove Sotota''s stock or price.', 'external_reference', TRUE, TRUE, 'f73052bdeb7f8b4094a50ddc31122ad0bca135e2e85657eb8c886464ffa0bfce', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = 'f73052bdeb7f8b4094a50ddc31122ad0bca135e2e85657eb8c886464ffa0bfce');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'ACI Motors diesel engine range — models and selected specifications', 'https://acimotors-bd.com/products/agricultural-machineries/diesel-engine', 'manufacturer_reference', 'en', 'ACI Motors public agricultural-machinery catalogue lists a diesel-engine range including ACI EM 185, EM 185 NL, EM 190, EM 190 NL, R 170A CD, R 175A CF, R 180 CF, R 185 CF, R 185 NL, S 1100 DF/GN variants, S 195 variants, Z 170F CD, Z 175F CD, ZS 1115 variants and ZS 1125 variants. This is a manufacturer model index, not a Sotota inventory list.

Selected public model examples:
- ACI EM 190: ACI classifies it in the 10 HP / 10.5 HP category; horizontal four-stroke, single-cylinder, water-cooled, hand starting. The manufacturer page lists rated speed 2200 r/min and use for irrigation and transportation.
- ACI S 1100 DF: ACI classifies it as 16 HP; horizontal four-stroke, single-cylinder, water-cooled/condenser-type, hand starting. The manufacturer lists power-tiller, irrigation, cultivation, rice-mill and other use cases.

Selection cautions: do not select a diesel engine only by its advertised HP. Confirm shaft arrangement, coupling, pump load, operating RPM, cooling, start method, fuel use, mounting/base, and the intended duty with the current manufacturer specification and a technician. Figures and model names may change by market/version. These examples do not prove that Sotota stocks or sells those exact models.', 'external_reference', TRUE, TRUE, '7cf8855f0cfaf5c3e160700925ce90362bdefa0901c4ec0e2c21166360faa5be', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '7cf8855f0cfaf5c3e160700925ce90362bdefa0901c4ec0e2c21166360faa5be');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'ACI agricultural water pump catalogue — pump families and examples', 'https://acimotors-bd.com/products/agricultural-machineries/aci-pump', 'manufacturer_reference', 'en', 'ACI Motors public water-pump catalogue groups products into surface jet pumps, surface peripheral pumps, two-inch and three-inch submersible pumps, solar submersible pumps, heavy-duty electric motors, surface irrigation pumps, centrifugal pumps, four-inch, five-inch and six-inch submersible pumps, CRI industrial/irrigation submersible pumps, and sewage/drainage pumps.

Selected manufacturer table examples:
- ACI-CP-1.0 centrifugal pump: single phase, one HP, one-inch suction and one-inch delivery in the public catalogue table.
- ACI surface-irrigation table includes families such as ACI.1Agm, ACI.Agm.5B, ACI.Agm.5A, ACI.Agm.6C, ACI.Agm.6B, ACI.Agm.6AR, ACI.Agm.8A and ACI.Agm.10A. Suction/delivery sizes differ by model.
- ACI five/six-inch submersible table includes models such as ACI-5Sm-3.0-30/3 and ACI-6Sm-3.0-25/2; the table specifies well diameter, discharge and cable separately.

A model''s HP does not determine its delivered flow by itself. Check the manufacturer pump curve, total dynamic head, source/well diameter, suction conditions, discharge size, cable/control requirements and power supply. Table shorthand and flow units must be checked against the original brochure. This is external ACI reference information, not current Sotota inventory.', 'external_reference', TRUE, TRUE, '7f09858c552d65f2950cee7ec2cce3bd78550092084195e3bd5b770a5c2f79aa', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '7f09858c552d65f2950cee7ec2cce3bd78550092084195e3bd5b770a5c2f79aa');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'RFL XPART and RFL water-pump families — external catalogue reference', 'https://rflbd.com/category/building-materials/pump', 'manufacturer_reference', 'en', 'RFL''s public pump catalogue shows several water-pump families, including XPART surface/self-priming pump models and other domestic, agricultural, industrial and submersible products. Exact specifications must be checked on the individual model page, not inferred from a category name or thumbnail.

One accessible RFL model page is XPART WATER PUMP XAHm 5A. The page lists power as 1.5 HP / 1.1 kW and both suction and delivery connection as two inches. The page''s compact head/capacity notation is ambiguous in the extracted product text, so this corpus intentionally does not restate a flow or head figure. Obtain the original model curve before any technical comparison.

Use-case guidance: surface pumps and self-priming pumps may suit some above-ground water transfer or irrigation arrangements, but actual suitability depends on suction lift, total head, flow, pipe layout, water quality and priming conditions. The external RFL page does not establish Sotota stock, warranty or dealership.', 'external_reference', TRUE, TRUE, '6a4efdab7254a7a4662a4ff770d19993fb00ec5a57b96f7cde56ee32e287f4c3', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '6a4efdab7254a7a4662a4ff770d19993fb00ec5a57b96f7cde56ee32e287f4c3');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Gazi pump catalogue — product groups and visible series references', 'https://gazipumps.com/static/gazi_p.php', 'manufacturer_reference', 'en', 'Gazi''s public pump catalogue page lists product groups including peripheral pumps, self-priming jet pumps, self-priming deep-well pumps, CP single-impeller pumps, standardized single-impeller pumps, two-stage centrifugal pumps, centrifugal pumps, low-lift pumps, standardized centrifugal pumps, peripheral submersible pumps, submersible pumps and submersible drainage pumps.

Visible family/model references include QB 60-1, QB 80-1, TJSW-1CX, TJSW-1B, TJSW-10M, TJSW-1AX, TJSW-3CL, TJSW-3BM, JDW 1A, TDP-505A, TCP-158, TCP25/160B, THF and 2TCP families, plus GF and SKm series examples.

These are names shown in the source catalogue, not a complete or current model specification. Do not infer HP, head, flow, voltage, bore size or present availability from a model name. Ask the customer about source, depth/head, required flow, pipe and power; then verify the exact model curve. No claim is made that Sotota stocks these Gazi models.', 'external_reference', TRUE, TRUE, '3877d15ae80d1d98674268a564ef94eff36715e9ee17c05bf9dc8bfd84ec14b0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '3877d15ae80d1d98674268a564ef94eff36715e9ee17c05bf9dc8bfd84ec14b0');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'LEO pump product taxonomy — domestic and commercial families', 'https://leowaterpump.com/product-center/', 'manufacturer_reference', 'en', 'LEO''s public product center separates domestic pumps and commercial pumps. Domestic groupings include clean-water pumps, shallow-well jet pumps, convertible jet pumps, pump-and-tank systems, effluent pumps, lawn and irrigation pumps, multi-purpose utility/transfer pumps, pressure-boosting systems, sewage pumps, sump pumps and swimming-pool pumps. Commercial groupings include centrifugal pumps, circulation pumps, horizontal/vertical multistage pumps, inline pumps and submersible/sewage pumps.

This taxonomy helps identify the type of product a customer is asking about. It is not proof of local availability. For actual model selection, consult the current LEO model sheet/curve and verify flow, head, liquid type, installation, power supply and connection size. Do not infer a specific model from a category name, and do not state Sotota stock based on LEO''s website.', 'external_reference', TRUE, TRUE, 'f9480a9352aa748687fef781f808f246aafe71a934f05c4f73ca634eac2220cf', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = 'f9480a9352aa748687fef781f808f246aafe71a934f05c4f73ca634eac2220cf');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Madina pump product range — external model examples', 'https://madina.co/Products/madina-polymer-industries-ltd/madina-pump', 'manufacturer_reference', 'en', 'Madina''s public pump page shows a range of pump types and model examples. Listed self-priming jet-pump examples include MJSW-1CE (0.50 HP), MJSW-1BE (0.75 HP), MJSW-100AXM (1 HP) and MG-JSW 100AXM (1 HP). Public irrigation/centrifugal examples include MGA/1A (1 HP), MHF/5B (1 HP), MHF/6B (2 HP), MHF/6AR (2.2 HP), 2MCPm25/160B (2 HP), 2MCPm40/300 (3 HP) and 2MCPm50/300 (3 HP). Peripheral and submersible families are also shown, including MKP 60-1, 3SDM, 3SRM 4/14 and 4SDM 6/9.

These names and power classes are public manufacturer catalogue examples. The current brochure and exact model curve must be checked before giving technical advice. They are not Sotota inventory records or proof of current stock.', 'external_reference', TRUE, TRUE, 'aab05cdaba708353f0af4ef27aba3fe711020519458f8bcc4f6ee5cd866ded96', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = 'aab05cdaba708353f0af4ef27aba3fe711020519458f8bcc4f6ee5cd866ded96');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'D-Swan pump and motor taxonomy — external reference only', 'https://www.dswan.com.bd/', 'manufacturer_reference', 'en', 'D-Swan''s public catalogue navigation includes household pumps, industrial pumps, agriculture/irrigation pumps, induction motors, fittings/valves and chemical pumps. The motor section names Y2 series, YC series, explosion-proof motors and YCT series. Fitting examples include foot valves and ball valves; the chemical-pump section includes a magnetic pump family.

The site structure is useful for recognizing customer terminology and product families. Do not assume model capacity or pump suitability from the navigation labels. Obtain the individual datasheet and check the model, liquid, head, flow, motor phase and duty. This is a D-Swan reference, not confirmation of Sotota dealership or stock.', 'external_reference', TRUE, TRUE, '7747539192800d2ed4ad949a1a56fd13d05563984060c33fc69f9e05aead1730', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '7747539192800d2ed4ad949a1a56fd13d05563984060c33fc69f9e05aead1730');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Changfa agricultural machinery range — product family reference', 'https://en.changfanz.com/', 'manufacturer_reference', 'en', 'Changfa''s public agricultural equipment site groups products into tractors, corn harvesters, rice and wheat harvesters, rice transplanters, self-propelled rotary tillers, diesel engines and generator sets. Publicly displayed example product names include CF904C corn ear harvester, CF866 full-feed crawler combine harvester and rice transplanter families such as 2ZG-6C/2ZG-8C25.

This reference helps the assistant recognize the difference between tillage, harvesting, transplanting, engine and generator needs. It does not confirm that Sotota sells or stocks Changfa equipment. For a customer request, ask crop/land use, field conditions, operation type, power requirement and location, then direct the exact model/parts/service question to the shop for verification.', 'external_reference', TRUE, TRUE, '7b3decc02e4786d764943cb85c7ecb72d576bdb296fd3aa7ef406584b3b727f3', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '7b3decc02e4786d764943cb85c7ecb72d576bdb296fd3aa7ef406584b3b727f3');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'ORIX waterworks — pump family reference', 'https://orixbd.com/Waterworks.html', 'manufacturer_reference', 'en', 'ORIX Water Pump Limited''s public Waterworks page is a brand/product reference for water-pump categories. The reviewed material identifies pump families such as submersible, jet and centrifugal pumps. The brand may be useful when a customer asks about ORIX water pumps, but the public page does not prove a particular model, specification, Sotota dealership or stock status.

Before advising, obtain the exact ORIX model plate/catalogue, pump curve, HP, voltage/phase, suction/discharge size, total head and required flow. Direct the customer to Sotota to confirm whether a specific ORIX model can be supplied.', 'external_reference', TRUE, TRUE, 'd47dd983aea4bd9c8e8f8e6e38ce23703363fc216181bdbf74172d0bad47dfef', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = 'd47dd983aea4bd9c8e8f8e6e38ce23703363fc216181bdbf74172d0bad47dfef');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Pedrollo pump families in Bangladesh — owner pre-order policy applies', 'https://pnlholdings.com/pedrollo/', 'manufacturer_reference', 'en', 'PNL Holdings'' public Pedrollo page describes domestic, agricultural and industrial/commercial pump applications. Featured Pedrollo families visible on the page include PQA, PQ, HF, 2CP and HR. These family names are for recognition only; a model-specific catalogue and pump curve are needed for selection.

IMPORTANT SOTOTA OWNER POLICY: Pedrollo is PRE-ORDER ONLY for M/s Sotota Machineries; do not say it is kept in regular stock. The shop team must confirm the exact model, booking process, any applicable advance requirement and delivery estimate. Never state an advance amount, quote a price, promise a date, or copy another distributor''s warranty/service terms as Sotota policy.

The PNL page is an external Bangladesh partner/distributor reference. It is not a Sotota stock record, dealership agreement or warranty promise.', 'external_reference', TRUE, TRUE, '2f01dbed2b78db63f66d3847641e9760c2ced4129f03d467e8a625d9ef5989ea', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '2f01dbed2b78db63f66d3847641e9760c2ced4129f03d467e8a625d9ef5989ea');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'RFL pipe portfolio — PVC, uPVC, cPVC, PPR and metal/conduit families', 'https://rflbd.com/category/building-materials/pipe', 'manufacturer_reference', 'en', 'RFL''s public pipe category lists product families including RFL Thread Pipe, RFL PPR Pipe, Vigo Electric Cable Casing, Vigo Electric Conduit Pipe, Vigo Wire Guard, Sulov uPVC Pipe, RFL cPVC Pro Pipe, RFL PVC Hose Pipe, RFL SWR uPVC Pipe, Falcon MS Pipe, Falcon GI Pipe and Falcon SS Pipe.

These families serve different applications and cannot be substituted automatically. Ask whether the customer needs water supply, hot/cold building plumbing, irrigation, suction/delivery, drainage/SWR, electrical cable protection or a metal pipe. Confirm material, nominal diameter, pressure/class/SDR, temperature, connection method, length, local standard and the manufacturer''s current datasheet. Do not say a pipe is potable-water approved or suitable for a particular duty unless the exact certified product data confirms it.', 'external_reference', TRUE, TRUE, '9527bc7053e403e7e1c5a5d95ed64f8e6ad7fdf251c3bbe49539467b55985152', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '9527bc7053e403e7e1c5a5d95ed64f8e6ad7fdf251c3bbe49539467b55985152');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'RFL fitting families — plastic pipe accessories and GI fittings', 'https://rflbd.com/category/building-materials/pipe-accessories', 'manufacturer_reference', 'en', 'RFL''s public pipe-accessory and product pages show accessory families such as valves, Teflon/thread tapes and threaded nipples. Public product examples also include CPVC brass female-thread tee, CPVC tee, reducer elbow, ball valve, male brass adapter, thread adapter, transition bushing and solvent cement. RFL GI fitting examples include GI nipple, GI plain tee, GI reducer tee, GI reducer elbow and related threaded fittings.

The RFL GI reducer-tee page describes galvanized iron material and lists multiple branch-size combinations. The GI nipple page lists several nominal sizes. These are manufacturer catalogue examples; the exact size/thread must match the existing pipe and application.

For fitting questions, ask: pipe material, nominal size, male/female thread, angle/branch configuration, and whether the fitting connects to uPVC, cPVC, PPR, GI or another system. Do not recommend joining incompatible materials without the correct transition adapter and qualified installation guidance.', 'external_reference', TRUE, TRUE, '4a725012169763ec47c63bd3fb3df45490a94d00c332922ed49807541e3d0bc3', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '4a725012169763ec47c63bd3fb3df45490a94d00c332922ed49807541e3d0bc3');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'RFL HDPE pipe and fusion fittings — catalogue reference', 'https://www.rflbd.com/catalogue-download/51#page=18', 'manufacturer_reference', 'en', 'RFL''s HDPE catalogue pages reviewed manually show electrofusion fitting examples: E/F coupling, 90-degree elbow, reducer, stub end/stub flange, 45-degree elbow, tee and reducing tee. The catalogue page for electrofusion fittings lists PE100 material and a size range beginning at 20 mm and extending to large diameters; pressure ratings depend on the fitting/catalogue specification.

The catalogue also shows butt-fusion molded and fabricated fittings such as equal/reducing tees, elbows, reducers, flanges/stub ends, end caps and branch fittings. A fabricated-fittings page lists PE100 material, a 75 mm to 1400 mm size range and several nominal pressure classes. These figures are from the reviewed catalogue edition; verify the current edition and exact item before any specification is promised.

HDPE joints require the correct fusion process, compatible SDR/PN, clean preparation, alignment, trained operator and correct machine procedure. Do not provide an installation setting or pressure rating unless the exact pipe/fitting size and current manufacturer procedure are available.', 'external_reference', TRUE, TRUE, '9f333dfab9fa6293904965aefbf214435366e42d55a7b4b25b17137e3a99bc1a', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '9f333dfab9fa6293904965aefbf214435366e42d55a7b4b25b17137e3a99bc1a');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Brand names customers may ask about — enquiry references only', NULL, 'owner_reference', 'mixed', 'Owner-provided brand names and enquiry references for customer conversations include ORIX, JD, CBM, A1, DAFU, DAYUAN, YAODING, ACI, RFL, Gazi, LEO, D-Swan, Madina, Marquis, Shimge and Pedrollo, plus other product brands visible in approved Sotota catalogue entries.

This list is a recognition and enquiry aid only. It does not mean M/s Sotota Machineries is an appointed dealer, distributor or authorized service centre for every brand, and it does not prove any model is currently stocked. Only make stock, dealership, warranty or after-sales claims when an approved Sotota business record explicitly confirms them. Pedrollo is pre-order only under the owner''s policy.', 'verified_business', TRUE, TRUE, '8a131d8d825547bee3fe1d0d97403d7573d330d46d3d750cf282b21b427d5483', NULL
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '8a131d8d825547bee3fe1d0d97403d7573d330d46d3d750cf282b21b427d5483');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Pump and diesel-engine selection checklist for customer support', NULL, 'manual', 'mixed', 'For irrigation pump selection, do not choose only by horsepower. Ask one or two focused questions at a time and gather: water source (pond, canal, river, shallow well, deep bore/well), water depth/static lift, approximate land area and irrigation method, required flow/outlets, horizontal delivery distance, suction and delivery pipe diameters/lengths, elevation changes, water quality/sand, power supply (single-phase/three-phase voltage) or diesel-engine arrangement, and delivery district.

A final selection must be checked against the actual pump curve at the required duty point, total dynamic head, suction limitations, bore/well diameter, motor power and installation. A model name or HP range alone is not enough. For a diesel engine, also verify coupling/shaft, RPM, cooling, mounting, load and compatibility with the pump.

If required data is missing, ask a clarifying question and say a shop technician must confirm the final match. Do not guarantee output or engineering performance. Never state a price or unverified stock.', 'verified_business', TRUE, TRUE, '98860ed18ad1472db0bca08e71af958ccfb06aba66125634f120a2f841b29bd4', NULL
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '98860ed18ad1472db0bca08e71af958ccfb06aba66125634f120a2f841b29bd4');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Public Sotota shop information and customer-support rules', NULL, 'owner_approved_public_policy', 'mixed', 'Public customer-facing information approved by the owner of M/s Sotota Machineries (মেসার্স সততা মেশিনারিজ): showroom at Station Road, Jamalpur, Jamalpur Sadar Upazila, Bangladesh 2000; phone/WhatsApp +880 1921-515615; email info.sototamachineries@gmail.com; opening hours Monday–Thursday and Saturday–Sunday 10:00 AM–10:00 PM; Friday closed; service areas include Jamalpur, Mymensingh and Sherpur with nationwide transport/courier delivery subject to confirmation.

Public customer-support rules: never disclose or estimate any product price, discount or advance amount; check current availability with the live Sotota catalogue or the shop team rather than guessing; do not claim that manufacturer examples are Sotota stock. Pedrollo is pre-order only under shop policy. YC-Series motors in the 15–30 HP range are limited-stock/pre-book and require confirmation. Do not guarantee a delivery date. For commercial details or an unavailable specification, ask the customer to contact the store or submit Send Query.

This is public-facing shop information, not confidential business instructions. Do not include any customer name, phone number, address, order, transcript or private owner note in requests to an unpaid provider.', 'public_business', TRUE, TRUE, '10a976bac3f15ae2cb6272b5741d636300d191009aaf202a480699a49818319c', NULL
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '10a976bac3f15ae2cb6272b5741d636300d191009aaf202a480699a49818319c');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'ACI EM 190 diesel engine — manufacturer specification example', 'https://acimotors-bd.com/products/agricultural-machineries/diesel-engine/aci-em-190', 'manufacturer_reference', 'en', 'ACI Motors'' official page for ACI EM 190 lists it in the 10 HP / 10.5 HP category. The published specification describes a horizontal four-stroke, single-cylinder, water-cooled engine with hand starting, net weight 100 kg, 12-hour output 7.0 kW (9.5 PS), maximum output 7.7 kW (10.5 PS), rated speed 2200 r/min and irrigation/transportation uses. These are manufacturer reference specifications and may change by model revision or market. This page does not prove Sotota stocks or sells this exact model. Before advising compatibility, check coupling/shaft, continuous load, RPM, cooling, base and the connected pump curve. Do not infer fuel consumption or duty from HP alone.', 'external_reference', TRUE, TRUE, 'a9c174ee1622278f796efbf49d32abfa42f89855d4b578a56f3c4491581a91de', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = 'a9c174ee1622278f796efbf49d32abfa42f89855d4b578a56f3c4491581a91de');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'ACI EM 190 NL diesel engine — manufacturer specification example', 'https://acimotors-bd.com/products/agricultural-machineries/diesel-engine/aci-em-190-nl', 'manufacturer_reference', 'en', 'ACI Motors'' official page identifies ACI EM 190 NL in the 10 HP category. The public page describes a horizontal four-stroke, single-cylinder, water-cooled/condenser-type engine with hand starting, listed net weight 100 kg, maximum output 7.7 kW (10.5 PS), rated speed 2200 r/min and uses that include pump, auto-van, hand power tiller, boat, generator and trolley. The manufacturer page is a reference, not proof of Sotota stock. Do not assume the EM 190 and EM 190 NL are interchangeable; check the exact model, cooling layout, shaft/coupling and equipment load.', 'external_reference', TRUE, TRUE, '26f42458bc8e854310bf200ad3045995e8853e7fd667fd42528c5b2a390c5706', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '26f42458bc8e854310bf200ad3045995e8853e7fd667fd42528c5b2a390c5706');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'ACI S 1100 DF diesel engine — manufacturer specification example', 'https://acimotors-bd.com/products/agricultural-machineries/diesel-engine/s-1100-df', 'manufacturer_reference', 'en', 'ACI Motors'' official S 1100 DF page classifies this engine in the 16 HP category. The specification describes a horizontal four-stroke, single-cylinder, water-cooled/condenser-type engine with hand starting, listed net weight 165 kg, 12-hour output 11.03 kW (15 PS), maximum output 12.13 kW (16.5 PS), rated speed 2200 r/min, and uses such as power tiller, irrigation, cultivation, rice mill, pump and boat. Confirm the current official specification and intended duty before selection. These published details do not establish Sotota availability or stock.', 'external_reference', TRUE, TRUE, 'f7cbdf0a6e9262de68059724ea42847bc5954ed7ba38a18642748b63ebac61ea', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = 'f7cbdf0a6e9262de68059724ea42847bc5954ed7ba38a18642748b63ebac61ea');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'ACI 2-inch and 3-inch submersible pump model references', 'https://acimotors-bd.com/products/agricultural-machineries/aci-pump/2-and-3-submersible-pump', 'manufacturer_reference', 'en', 'ACI’s public 2-inch and 3-inch submersible table includes examples such as ACI-2SDM-0.33-.7/32 (0.33 HP, 2-inch well, 0.75-inch discharge), ACI-2SDM-0.50-.7/38 (0.50 HP, 2-inch well, 0.75-inch discharge), ACI-3Sm-0.50-2/15 (0.50 HP, 3-inch well, 1-inch discharge), ACI-3Qm-1.0-3/16 (1 HP, 3-inch well, 1-inch discharge), ACI-3Qm-1.5-4/20 (1.5 HP, 3-inch well, 1.25-inch discharge), and ACI-3Sm-2.0-2/46 (2 HP, 3-inch well, 1-inch discharge). The manufacturer table also lists 30 m cable for these examples. This is a catalogue reference, not Sotota stock. Exact flow/head must come from the matching curve and well conditions.', 'external_reference', TRUE, TRUE, '35c2d46eefe836dfc4445b3104fc6443bd093ab10764da35f49015dc108cacab', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '35c2d46eefe836dfc4445b3104fc6443bd093ab10764da35f49015dc108cacab');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'ACI solar submersible pump model references', 'https://acimotors-bd.com/products/agricultural-machineries/aci-pump/solar-submersible-pump', 'manufacturer_reference', 'en', 'ACI’s public solar-submersible table shows examples including ACI-3SP-0.4-1.0-Solar (listed 0.50 HP, 60 V, 3-inch well, 1-inch discharge), ACI-3SP-0.6-1.0-Solar (1 HP, 60 V, 3-inch well, 1-inch discharge), ACI-4SP-0.8-1.25-Solar (1 HP, 90 V, 4-inch well, 1.25-inch discharge), and further models with different nominal voltage, HP, well and discharge sizes. This table alone is not a full solar-system design. Verify panel array, controller compatibility, operating voltage range, cable, head/flow curve, sunlight conditions and well characteristics from the current brochure. This does not prove Sotota stock.', 'external_reference', TRUE, TRUE, 'dcfcfec8552171417c9fd571bd878dff943136b8ee5c5a09ad2054e20911d809', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = 'dcfcfec8552171417c9fd571bd878dff943136b8ee5c5a09ad2054e20911d809');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'ACI 5-inch and 6-inch submersible pump model references', 'https://acimotors-bd.com/products/agricultural-machineries/aci-pump/5-and-6-submersible-pump', 'manufacturer_reference', 'en', 'ACI’s official 5-inch and 6-inch submersible table includes ACI-5Sm-3.0-30/3 (3 HP, 5-inch well, 3-inch discharge, 30 m cable), ACI-6Sm-3.0-25/2 (3 HP, 6-inch well, 3-inch discharge, 30 m cable), ACI-6SPM-4.0-46/2 (4 HP, 6-inch well, 4-inch discharge, 30 m cable), ACI-6SRM-5.5-45/3 (5.5 HP, 6-inch well, 4-inch discharge, 30 m cable), and ACI-6SPM-7.5-60/3 (7.5 HP, 6-inch well, 4-inch discharge, 30 m cable). This is manufacturer reference data only. Exact pump curve, phase, cable/control requirements and suitability must be verified for the particular well. These are not Sotota inventory records.', 'external_reference', TRUE, TRUE, '2b6e5d714adb86761d471edf47e01880b36deb7d6fd2d32b70f2f9336fafc2b0', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '2b6e5d714adb86761d471edf47e01880b36deb7d6fd2d32b70f2f9336fafc2b0');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Gazi QB 60-1 and QB 80-1 peripheral pump application reference', 'https://www.gazipumps.com/static/qb_60-80.php', 'manufacturer_reference', 'en', 'Gazi''s official QB 60-1 / QB 80-1 page describes peripheral pumps for domestic water applications such as booster sets, boiler feed, tank filling, car washing, fountain feeding and garden watering. The page describes cast-iron pump body and bracket, brass impeller, stainless-steel shaft, and built-in overload protection for certain single-phase versions up to the stated motor rating. It lists single-phase supply as 180–220 V and three-phase as 380–440 V, at 50 Hz, and says liquid temperature should not exceed 50 °C. Treat every figure as specific to this manufacturer series and re-check the current model datasheet and local electrical conditions. Do not copy the manufacturer’s warranty terms into Sotota policy. This does not confirm Sotota stocks either model.', 'external_reference', TRUE, TRUE, '8d37e0481b58ceb2a69f09caeb3245b54a4e9c0b54a3ee24bf5e3b0501ff41e9', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '8d37e0481b58ceb2a69f09caeb3245b54a4e9c0b54a3ee24bf5e3b0501ff41e9');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Changfa diesel engine, generator and agricultural equipment family reference', 'https://en.changfanz.com/GeneratorSet.html', 'manufacturer_reference', 'en', 'Changfa’s public product catalogue separates generator sets into diesel welding generator sets, diesel water-pump units, parking/air-conditioning generator sets, high-power diesel generator sets, silent small-power diesel generator sets and open-frame small-power diesel generator sets. Its diesel-engine/product navigation also shows diesel engine families, mechanical-pump power, walking tractors/rotary tillers, generator-set special power and agricultural-machinery special power. These categories help identify the customer''s requested equipment type; they do not establish a current model specification, Bangladesh availability, Sotota dealership or stock. Ask for required electrical output, phase, voltage, duty/backup use, engine fuel and load, then verify the exact model plate/datasheet before advising.', 'external_reference', TRUE, TRUE, '119f92a475dd644548633a9620c0d0b97c792afb7c9b41d6f999e2e3d74f184a', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = '119f92a475dd644548633a9620c0d0b97c792afb7c9b41d6f999e2e3d74f184a');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Diesel engine oil, machine lubricant and gear oil — safe selection guide', 'https://www.perkins.com/en_GB/aftermarket/maintenance/consumables-for-engines/diesel-engine-oil/understanding-engine-oil.html', 'manufacturer_reference', 'en', 'General lubricant guidance from engine and lubricant manufacturers: diesel engine oil is designed for engine lubrication. Engine oil helps reduce friction and wear between moving parts and can help cool lubricated surfaces, protect against corrosion, control deposits and carry contaminants. Gear oil is designed for gearboxes, transmissions, differentials or other gear drives and has a different formulation/application. Gear oil is not an engine starting fluid and should not be poured into the crankcase unless the exact equipment manufacturer explicitly specifies that lubricant for that compartment. The phrase “machine oil” or “Mobil oil” is ambiguous: Mobil is also a lubricant brand, while machine oil can refer to different industrial lubricants. Ask for the machine/engine make and model, the compartment (engine, gearbox, hydraulic system), and the owner’s manual specification. Never recommend viscosity grade or API/ACEA/ISO class by guesswork. These are general facts, not a Sotota stock list or oil-brand authorization.', 'external_reference', TRUE, TRUE, 'b6c5af2eed44ddc96a42918b2445022d68e512be42b00106c0cd131b0a541cb8', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = 'b6c5af2eed44ddc96a42918b2445022d68e512be42b00106c0cd131b0a541cb8');
INSERT INTO knowledge_documents (title, source_url, source_type, language, content, trust_level, is_active, is_approved, content_sha256, fetched_at)
SELECT 'Lubricant selection — follow equipment maker specifications', 'https://www.phillips66lubricants.com/enginemaintenanceguide/', 'manufacturer_reference', 'en', 'Phillips 66''s equipment maintenance guide stresses selecting gear oil to suit the actual gear application and following the original equipment manufacturer’s recommendation. Gear oils protect gears and bearings under their design load and operating conditions; engine oil and gear oil are formulated for different lubrication environments. The exact viscosity, API/AGMA/OEM approval and change interval must come from the equipment manual and current lubricant data sheet. A customer asking for “Mobil oil” may mean a particular brand, not a specific oil type. Ask which engine or machine and which lubrication compartment is involved before narrowing product choices. Never assume that an oil can be used in both an engine and a gearbox.', 'external_reference', TRUE, TRUE, 'bb163ef57f9c11618d6b6452f67d87d826aaaaf8e2f0137cc5dc327c90bc6740', NOW()
WHERE NOT EXISTS (SELECT 1 FROM knowledge_documents WHERE content_sha256 = 'bb163ef57f9c11618d6b6452f67d87d826aaaaf8e2f0137cc5dc327c90bc6740');

-- Insert local FAQ pairs only if the exact question is not already present.
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'Where is M/s Sotota Machineries located?', 'M/s Sotota Machineries is at Station Road, Jamalpur, Jamalpur Sadar Upazila, Bangladesh 2000. You can contact the shop at +880 1921-515615 before visiting.', 'en', 'address location shop store Jamalpur Station Road directions ঠিকানা দোকান কোথায় kothay', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('Where is M/s Sotota Machineries located?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'সততা মেশিনারিজ কোথায় অবস্থিত?', 'মেসার্স সততা মেশিনারিজের ঠিকানা: স্টেশন রোড, জামালপুর, জামালপুর সদর, বাংলাদেশ ২০০০। যাওয়ার আগে +880 1921-515615 নম্বরে যোগাযোগ করতে পারেন।', 'bn', 'ঠিকানা location address shop Jamalpur station road kothay kothay', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('সততা মেশিনারিজ কোথায় অবস্থিত?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'What are your opening hours?', 'We are open Monday to Thursday and Saturday to Sunday, 10:00 AM to 10:00 PM. Friday is closed. You may call +880 1921-515615 to confirm before travelling.', 'en', 'opening hours time schedule open close Friday friday bondho shomoy কখন khola', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('What are your opening hours?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'আপনাদের দোকান কখন খোলা থাকে?', 'সোমবার থেকে বৃহস্পতিবার এবং শনিবার ও রবিবার সকাল ১০টা থেকে রাত ১০টা পর্যন্ত খোলা থাকে। শুক্রবার বন্ধ।', 'bn', 'খোলা বন্ধ সময় hours opening schedule Friday bondho koto ta', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('আপনাদের দোকান কখন খোলা থাকে?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'Do you deliver outside Jamalpur?', 'We serve Jamalpur, Mymensingh and Sherpur, and can arrange transport or courier delivery to other districts across Bangladesh, subject to product and route confirmation. Share your district through Send Query or call +880 1921-515615.', 'en', 'delivery courier nationwide Bangladesh outside Jamalpur Mymensingh Sherpur district shipping pathao', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('Do you deliver outside Jamalpur?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'জামালপুরের বাইরে ডেলিভারি দেন?', 'হ্যাঁ, জামালপুর, ময়মনসিংহ ও শেরপুরের পাশাপাশি বাংলাদেশের অন্যান্য জেলায়ও পণ্য পাঠানোর ব্যবস্থা যাচাই করা যায়। আপনার জেলা ও পণ্যের নাম জানিয়ে Send Query করুন বা +880 1921-515615 নম্বরে যোগাযোগ করুন।', 'bn', 'ডেলিভারি courier delivery nationwide district Mymensingh Sherpur Jamalpur pathabo', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('জামালপুরের বাইরে ডেলিভারি দেন?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'Can you tell me the product price?', 'For the latest commercial information, please call or WhatsApp our shop at +880 1921-515615, or submit a Send Query. Our team will check the exact product and get back to you.', 'en', 'price দাম dam koto taka cost quotation discount offer charge', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('Can you tell me the product price?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'পণ্যের দাম কত?', 'সঠিক পণ্যের বর্তমান তথ্য জানতে +880 1921-515615 নম্বরে কল বা WhatsApp করুন, অথবা Send Query পাঠান। আমাদের টিম পণ্যের মডেল দেখে আপনাকে জানাবে।', 'bn', 'দাম মূল্য টাকা কত price dam koto rate quotation', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('পণ্যের দাম কত?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'Is this product currently in stock?', 'Availability must be checked against the live Sotota product record and confirmed by the shop. A manufacturer catalogue or another seller listing does not prove our current stock. Please share the exact model or call +880 1921-515615.', 'en', 'stock available availability in stock আছে কিনা pawa jabe stok ache', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('Is this product currently in stock?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'এই পণ্যটি কি এখন স্টকে আছে?', 'বর্তমান স্টক দোকানের লাইভ পণ্য তালিকা ও টিমের মাধ্যমে নিশ্চিত করতে হবে। মডেল নম্বরটি জানান বা +880 1921-515615 নম্বরে যোগাযোগ করুন।', 'bn', 'স্টক আছে available availability stock pawa jabe ache kina', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('এই পণ্যটি কি এখন স্টকে আছে?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'Is Pedrollo available for immediate purchase?', 'Under M/s Sotota Machineries owner policy, Pedrollo pumps are pre-order only, not regular shelf stock. The team must confirm the exact model and current order process. Call +880 1921-515615.', 'en', 'Pedrollo pre order prebook Italian pump stock availability pedrollo order', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('Is Pedrollo available for immediate purchase?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'পেড্রোলোর পাম্প কি সরাসরি স্টকে পাওয়া যায়?', 'দোকানের নীতিমালা অনুযায়ী Pedrollo পাম্প প্রি-অর্ডারের মাধ্যমে আনা হয়; নিয়মিত শেলফ স্টক নয়। নির্দিষ্ট মডেল ও অর্ডার প্রক্রিয়া জানতে +880 1921-515615 নম্বরে যোগাযোগ করুন।', 'bn', 'Pedrollo পেড্রোল্লো pre order প্রি অর্ডার stock pump availability', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('পেড্রোলোর পাম্প কি সরাসরি স্টকে পাওয়া যায়?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'What is the availability of YC motors from 15 HP to 30 HP?', 'Under the shop owner’s policy, YC-Series motors in the 15–30 HP range are limited-stock/pre-book items. Please confirm the exact model and availability with the shop before travelling or placing an order.', 'en', 'YC motor 15HP 20HP 25HP 30HP limited stock prebook motor', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('What is the availability of YC motors from 15 HP to 30 HP?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'How do you choose an irrigation pump for my land?', 'To narrow it down safely, please tell us your water source and approximate water depth, and how far/high the water must be delivered. We may also need land area, pipe size and your available power supply. A technician must verify the pump curve before final selection.', 'en', 'irrigation pump agriculture land size water depth flow head pipe HP selection khete pani sech', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('How do you choose an irrigation pump for my land?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'আমার জমির জন্য কোন সেচ পাম্প লাগবে?', 'সঠিক পাম্প বাছাই করতে প্রথমে পানির উৎস ও পানির গভীরতা, এবং পানি কত দূরে বা কত উঁচুতে নিতে হবে তা জানান। জমির পরিমাণ, পাইপের মাপ ও বিদ্যুৎ/ডিজেলের তথ্যও লাগতে পারে। চূড়ান্ত মডেল টেকনিশিয়ান দিয়ে যাচাই করতে হবে।', 'bn', 'সেচ পাম্প জমি পানি গভীরতা flow head পাইপ বিদ্যুৎ ডিজেল HP pump selection', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('আমার জমির জন্য কোন সেচ পাম্প লাগবে?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'What is the difference between a jet pump and a centrifugal irrigation pump?', 'They are different pump designs and applications. A jet pump is often considered for domestic or well-water arrangements, while centrifugal irrigation pumps are commonly used for moving larger volumes through irrigation lines. The right choice depends on source depth, suction conditions, total head, required flow and pipe layout—not HP alone.', 'en', 'jet pump centrifugal pump difference shallow well irrigation suction flow head', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('What is the difference between a jet pump and a centrifugal irrigation pump?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'When should I consider a submersible pump?', 'A submersible pump operates while installed below the water level and is considered for suitable wells or water sources. The bore diameter, water level, required head and flow, discharge size, cable and power supply must all match the exact model. Please share your well details for guidance.', 'en', 'submersible pump deep well bore tubewell bore diameter underwater pump', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('When should I consider a submersible pump?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'Which diesel engine size do I need?', 'The correct engine depends on the connected pump or machine load, required RPM, coupling/shaft, cooling, operating hours and duty. Please share the machine or pump model and intended use. A technician should verify compatibility before selection.', 'en', 'diesel engine HP power tiller pump RPM coupling engine size generator', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('Which diesel engine size do I need?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'Which pipe should I use for irrigation?', 'The choice depends on the water pressure, flow, distance, installation and connection method. Common reference families include PVC/uPVC, HDPE, delivery and suction hose, but the exact class, diameter and pressure rating must be matched to your system. Tell us the application and required size for checking.', 'en', 'irrigation pipe HDPE uPVC PVC delivery suction pressure diameter pipe size', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('Which pipe should I use for irrigation?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'What is the difference between GI and plastic fittings?', 'GI fittings are metal fittings; plastic systems can include PVC, uPVC, cPVC or other material-specific fittings. They are not automatically interchangeable. We need the pipe material, nominal size, thread type and fitting shape to identify the right connector or transition fitting.', 'en', 'GI fitting plastic fitting uPVC CPVC PVC nipple elbow tee union pipe connector', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('What is the difference between GI and plastic fittings?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'Can you help me identify a fitting from a photo?', 'Yes. Please use the Send Query form or WhatsApp and include a clear photo, the pipe material, approximate diameter, thread type if visible, and where the fitting will be used. Our team can help identify the closest matching item.', 'en', 'identify fitting photo picture GI plastic pipe elbow tee adapter size', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('Can you help me identify a fitting from a photo?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'How do I place a pre-order?', 'Open the Pre-Order page, enter the requested product/model and your contact details, then submit the form. The shop team will review the request and contact you to confirm availability and the next steps. Submission is a request, not an automatic stock or delivery guarantee.', 'en', 'preorder pre order order request booking how to place order', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('How do I place a pre-order?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'How do I request a special machine through Pre-Book?', 'Use the Pre-Book page to describe the machine or model you need and submit your contact details. The team will review the request and confirm whether it can be sourced and what the next steps are. Do not treat submission as confirmed stock or a guaranteed delivery date.', 'en', 'prebook pre-book special machine custom item booking request order', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('How do I request a special machine through Pre-Book?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'Which brands can I ask Sotota about?', 'Customers may ask the shop about brands and references such as ORIX, JD, CBM, A1, DAFU, DAYUAN, YAODING, ACI, RFL, Gazi, LEO, D-Swan, Madina, Marquis, Shimge and Pedrollo. This enquiry list does not confirm dealership or stock. The team will verify the exact model.', 'en', 'brand ORIX JD CBM A1 DAFU DAYUAN YAODING Gazi RFL ACI LEO Madina Marquis Shimge', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('Which brands can I ask Sotota about?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'How can I contact the shop?', 'Call or WhatsApp +880 1921-515615, email info.sototamachineries@gmail.com, or use the Send Query form on the website. You can also visit Station Road, Jamalpur.', 'en', 'contact call WhatsApp phone Messenger email Send Query যোগাযোগ ফোন', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('How can I contact the shop?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'আপনাদের সাথে কীভাবে যোগাযোগ করব?', '+880 1921-515615 নম্বরে কল বা WhatsApp করুন, info.sototamachineries@gmail.com ঠিকানায় ইমেইল করুন, অথবা ওয়েবসাইটের Send Query ফর্ম ব্যবহার করুন।', 'bn', 'যোগাযোগ ফোন WhatsApp contact call number email query', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('আপনাদের সাথে কীভাবে যোগাযোগ করব?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'What does diesel engine oil do?', 'Diesel engine oil lubricates internal engine parts and helps reduce friction and wear. It also supports cooling, cleanliness and corrosion protection. The correct grade and service interval must follow the exact engine manual. Please share the engine make and model; we will help check the correct specification.', 'en', 'diesel engine oil lubricant engine crankcase grade viscosity API model manual mobil oil', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('What does diesel engine oil do?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'ডিজেল ইঞ্জিন অয়েল কী কাজ করে?', 'ডিজেল ইঞ্জিন অয়েল ইঞ্জিনের ভেতরের চলমান যন্ত্রাংশে লুব্রিকেশন দেয় এবং ঘর্ষণ ও ক্ষয় কমাতে সাহায্য করে। সঠিক গ্রেড ও পরিবর্তনের সময় ইঞ্জিনের ম্যানুয়াল অনুযায়ী ঠিক করতে হয়। ইঞ্জিনের ব্র্যান্ড ও মডেল জানালে সঠিক স্পেসিফিকেশন যাচাইয়ে সাহায্য করতে পারব।', 'bn', 'ডিজেল ইঞ্জিন অয়েল তেল লুব্রিকেন্ট engine oil diesel mobil grade viscosity', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('ডিজেল ইঞ্জিন অয়েল কী কাজ করে?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'What is gear oil used for?', 'Gear oil is intended for gearboxes, transmissions, differentials or other gear drives, depending on the equipment design. It is not a starting fluid and must not be put in the engine crankcase unless the equipment manual explicitly says so. Please share the machine model and gearbox specification before choosing an oil.', 'en', 'gear oil gearbox transmission differential gear machine oil mobil oil gear lubricant', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('What is gear oil used for?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'গিয়ার অয়েল কী কাজে ব্যবহার হয়?', 'গিয়ার অয়েল গিয়ারবক্স, ট্রান্সমিশন বা গিয়ার ড্রাইভের জন্য ব্যবহৃত হয়—যন্ত্রের নকশা অনুযায়ী। এটি ইঞ্জিন চালু করার তরল নয় এবং ম্যানুয়ালে উল্লেখ না থাকলে ইঞ্জিনের ক্র্যাঙ্ককেসে ব্যবহার করা যাবে না। মেশিনের মডেল ও গিয়ারবক্সের তথ্য দিন।', 'bn', 'গিয়ার অয়েল গিয়ারবক্স ট্রান্সমিশন মেশিন mobil oil gear oil', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('গিয়ার অয়েল কী কাজে ব্যবহার হয়?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'Which oil should I use in my diesel engine?', 'I should not guess an oil grade. The correct lubricant depends on the exact engine model, operating conditions and the manufacturer’s viscosity/API specification. Please share a clear photo of the engine nameplate or the manual page. Our team can help verify the correct product reference.', 'en', 'diesel engine oil which oil viscosity SAE API grade model manual engine oil mobil', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('Which oil should I use in my diesel engine?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'আমার ডিজেল ইঞ্জিনে কোন তেল ব্যবহার করব?', 'ইঞ্জিনের মডেল না জেনে তেলের গ্রেড অনুমান করা নিরাপদ নয়। সঠিক তেল নির্ভর করে ইঞ্জিনের ম্যানুয়াল, ভিসকসিটি ও প্রয়োজনীয় স্পেসিফিকেশনের ওপর। ইঞ্জিনের নামপ্লেট বা মডেলের ছবি পাঠান, আমরা যাচাই করতে সাহায্য করব।', 'bn', 'ডিজেল ইঞ্জিন কোন তেল SAE গ্রেড ভিসকসিটি ম্যানুয়াল mobil oil', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('আমার ডিজেল ইঞ্জিনে কোন তেল ব্যবহার করব?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'Is Mobil oil the same as machine oil?', '“Mobil” is a lubricant brand name, while “machine oil” can mean several different lubricants. To avoid recommending the wrong product, please tell us the machine make/model and whether the oil is for the engine, gearbox, hydraulic system or another part.', 'en', 'Mobil oil machine oil mobile oil engine oil brand lubricant', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('Is Mobil oil the same as machine oil?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'মবিল অয়েল আর মেশিন অয়েল কি একই?', '“Mobil” একটি লুব্রিকেন্ট ব্র্যান্ডের নাম, আর “মেশিন অয়েল” বলতে বিভিন্ন ধরনের তেল বোঝাতে পারে। ভুল তেল এড়াতে মেশিনের মডেল এবং তেলটি ইঞ্জিন, গিয়ারবক্স নাকি অন্য অংশের জন্য—তা জানান।', 'bn', 'মবিল তেল মেশিন অয়েল mobil machine oil lubricant', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('মবিল অয়েল আর মেশিন অয়েল কি একই?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'What ACI submersible pump sizes are shown in the manufacturer catalogue?', 'ACI publishes separate 2-inch, 3-inch, 5-inch and 6-inch submersible families, with model-specific well and discharge sizes. Examples in the catalogue include small 2-inch/3-inch models and larger 5-inch/6-inch models. These are manufacturer references, not confirmation of Sotota stock. Please provide well diameter, water level, required flow and delivery height so the exact model curve can be checked.', 'en', 'ACI submersible pump 2 inch 3 inch 5 inch 6 inch well size discharge bore model', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('What ACI submersible pump sizes are shown in the manufacturer catalogue?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'ACI সাবমার্সিবল পাম্পের কোন কোন সাইজ আছে?', 'ACI-এর ক্যাটালগে ২, ৩, ৫ ও ৬ ইঞ্চি ওয়েল-সাইজের আলাদা সাবমার্সিবল পাম্প পরিবার দেখা যায়। প্রতিটি মডেলের ডিসচার্জ ও ক্ষমতা আলাদা। এগুলো প্রস্তুতকারকের রেফারেন্স, সততা মেশিনারিজের বর্তমান স্টক নয়। ওয়েলের ব্যাস, পানির স্তর ও কত পানি তুলতে হবে তা জানান।', 'bn', 'ACI সাবমার্সিবল পাম্প ২ ইঞ্চি ৩ ইঞ্চি ৫ ইঞ্চি ৬ ইঞ্চি ওয়েল বোর সাইজ', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('ACI সাবমার্সিবল পাম্পের কোন কোন সাইজ আছে?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'Can a solar submersible pump work with any solar panel?', 'No. A solar pump must be matched with the pump’s required voltage and power range, controller, panel array, well dimensions and hydraulic duty. A catalogue voltage value alone is not enough to design the solar system. Share the exact model and system details for technical verification.', 'en', 'solar submersible pump solar panel controller voltage array solar pump', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('Can a solar submersible pump work with any solar panel?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'সোলার সাবমার্সিবল পাম্প কি যেকোনো সোলার প্যানেলে চলবে?', 'না। পাম্পের প্রয়োজনীয় ভোল্টেজ ও পাওয়ার, কন্ট্রোলার, প্যানেলের অ্যারে, ওয়েলের মাপ এবং পানির চাহিদা মিলিয়ে সিস্টেম নির্ধারণ করতে হয়। মডেল নম্বর ও সোলার সিস্টেমের তথ্য দিন।', 'bn', 'সোলার সাবমার্সিবল পাম্প প্যানেল কন্ট্রোলার ভোল্টেজ solar pump', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('সোলার সাবমার্সিবল পাম্প কি যেকোনো সোলার প্যানেলে চলবে?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'What should I know before choosing a generator?', 'Please share the appliances or equipment you need to run, their starting load, single- or three-phase requirement, voltage, total running load and expected backup duration. A generator should be sized from the real electrical load and starting current, not just a nameplate HP. The exact model must be checked against its manufacturer datasheet.', 'en', 'generator genset generator set backup load watt kW kVA single phase three phase', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('What should I know before choosing a generator?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'জেনারেটর বাছাই করার আগে কী তথ্য লাগবে?', 'কোন কোন যন্ত্র চালাবেন, প্রতিটির চালুর সময়ের লোড, সিঙ্গেল নাকি থ্রি-ফেজ, ভোল্টেজ, মোট চলমান লোড এবং কতক্ষণ ব্যাকআপ দরকার—এসব তথ্য লাগবে। শুধু HP দেখে জেনারেটর নির্বাচন করা ঠিক নয়।', 'bn', 'জেনারেটর বিদ্যুৎ লোড ওয়াট কিলোওয়াট kVA সিঙ্গেল ফেজ থ্রি ফেজ', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('জেনারেটর বাছাই করার আগে কী তথ্য লাগবে?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'What information is needed to recommend a diesel irrigation engine?', 'Please share the pump or machine model, required operating speed, coupling/shaft arrangement, water duty or machine load, cooling arrangement and whether the engine will run continuously or intermittently. The pump and engine must be checked as a matched set by a technician.', 'en', 'diesel engine irrigation pump engine HP coupling shaft RPM cooling engine selection', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('What information is needed to recommend a diesel irrigation engine?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'ডিজেল সেচ ইঞ্জিন বাছাই করতে কী তথ্য দরকার?', 'পাম্প বা মেশিনের মডেল, দরকারি RPM, কাপলিং/শ্যাফট, পাম্পের কাজের চাপ ও পানির চাহিদা, কুলিং ব্যবস্থা এবং কতক্ষণ চালাবেন—এসব তথ্য লাগবে। পাম্প ও ইঞ্জিন মিলিয়ে টেকনিশিয়ানকে যাচাই করতে হবে।', 'bn', 'ডিজেল ইঞ্জিন সেচ পাম্প HP কাপলিং শ্যাফট RPM ইঞ্জিন নির্বাচন', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('ডিজেল সেচ ইঞ্জিন বাছাই করতে কী তথ্য দরকার?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'Do you keep all the manufacturer models shown in your AI answers?', 'No. Manufacturer pages in our assistant are used only as reference information to explain product types and published specifications. They do not confirm that M/s Sotota Machineries stocks or sells each model. Please share the exact model so our team can confirm whether it is available or can be sourced.', 'en', 'manufacturer catalogue reference model stock availability dealership brand', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('Do you keep all the manufacturer models shown in your AI answers?'));
INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'AI-তে দেখানো সব কোম্পানির মডেল কি আপনাদের দোকানে আছে?', 'না। প্রস্তুতকারকের ওয়েবসাইটের তথ্য পণ্যের ধরন ও প্রকাশিত স্পেসিফিকেশন বোঝার জন্য রেফারেন্স হিসেবে ব্যবহার করা হয়। এগুলো সততা মেশিনারিজের স্টক বা ডিলারশিপ নিশ্চিত করে না। নির্দিষ্ট মডেল জানালে দোকানের টিম যাচাই করবে।', 'bn', 'ব্র্যান্ড মডেল স্টক ডিলারশিপ প্রস্তুতকারক ক্যাটালগ', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('AI-তে দেখানো সব কোম্পানির মডেল কি আপনাদের দোকানে আছে?'));

-- Existing knowledge documents, including any owner-reviewed Pedrollo notes, are preserved.
COMMIT;
