-- Sotota Machineries V3.2
-- Add bilingual catalog fields and useful, admin-manageable product groupings.
-- Safe to run more than once. Existing products, bookings and reviews are preserved.

BEGIN;

ALTER TABLE products ADD COLUMN IF NOT EXISTS name_bn VARCHAR(250);
ALTER TABLE products ADD COLUMN IF NOT EXISTS brand_bn VARCHAR(100);
ALTER TABLE products ADD COLUMN IF NOT EXISTS description_bn TEXT;

ALTER TABLE categories ADD COLUMN IF NOT EXISTS name_bn VARCHAR(120);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS description_bn TEXT;

ALTER TABLE subcategories ADD COLUMN IF NOT EXISTS name_bn VARCHAR(120);
ALTER TABLE subcategories ADD COLUMN IF NOT EXISTS specification_template_bn TEXT;
ALTER TABLE reviews ADD COLUMN IF NOT EXISTS product_name VARCHAR(250);

ALTER TABLE prebook_offers ADD COLUMN IF NOT EXISTS product_name_bn VARCHAR(250);
ALTER TABLE prebook_offers ADD COLUMN IF NOT EXISTS product_brand_bn VARCHAR(100);
ALTER TABLE prebook_offers ADD COLUMN IF NOT EXISTS description_bn TEXT;
ALTER TABLE prebook_offers ADD COLUMN IF NOT EXISTS offer_deadline_bn VARCHAR(160);
ALTER TABLE prebook_offers ADD COLUMN IF NOT EXISTS reason_bn TEXT;

-- Add Bengali names and descriptions for the eight top-level catalogue categories.
-- Only fill blank values so an administrator's later edits are not overwritten.
UPDATE categories SET name_bn = COALESCE(NULLIF(name_bn, ''), 'যন্ত্রপাতি ও ইঞ্জিন'),
    description_bn = COALESCE(NULLIF(description_bn, ''), 'ডিজেল ইঞ্জিন, পাওয়ার টিলার ও কৃষি যন্ত্রপাতি') WHERE slug = 'machines';
UPDATE categories SET name_bn = COALESCE(NULLIF(name_bn, ''), 'জেনারেটর ও বিদ্যুৎ'),
    description_bn = COALESCE(NULLIF(description_bn, ''), 'জেনারেটর সেট, শ্যালো মেশিন ও অল্টারনেটর') WHERE slug = 'generators';
UPDATE categories SET name_bn = COALESCE(NULLIF(name_bn, ''), 'মোটর ও পাম্প'),
    description_bn = COALESCE(NULLIF(description_bn, ''), 'জেট, সেন্ট্রিফিউগাল ও সাবমার্সিবল পাম্প এবং মোটর') WHERE slug = 'motors';
UPDATE categories SET name_bn = COALESCE(NULLIF(name_bn, ''), 'তেল ও লুব্রিকেন্ট'),
    description_bn = COALESCE(NULLIF(description_bn, ''), 'ডিজেল ইঞ্জিন, কৃষি যন্ত্র ও গিয়ারবক্সের লুব্রিকেন্ট') WHERE slug = 'oils';
UPDATE categories SET name_bn = COALESCE(NULLIF(name_bn, ''), 'ঘর ও রান্নাঘর'),
    description_bn = COALESCE(NULLIF(description_bn, ''), 'বাথরুম, রান্নাঘর ও গৃহস্থালির প্রয়োজনীয় পণ্য') WHERE slug = 'home-kitchen';
UPDATE categories SET name_bn = COALESCE(NULLIF(name_bn, ''), 'প্লাম্বিং ফিটিংস'),
    description_bn = COALESCE(NULLIF(description_bn, ''), 'প্লাস্টিক, ইউপিভিসি ও জিআই পাইপ ফিটিংস') WHERE slug = 'fittings';
UPDATE categories SET name_bn = COALESCE(NULLIF(name_bn, ''), 'পাইপ ও পানি সরবরাহ'),
    description_bn = COALESCE(NULLIF(description_bn, ''), 'পিভিসি, ইউপিভিসি, এইচডিপিই ও মেটাল পাইপ') WHERE slug = 'pipes';
UPDATE categories SET name_bn = COALESCE(NULLIF(name_bn, ''), 'নলকূপ ও যন্ত্রাংশ'),
    description_bn = COALESCE(NULLIF(description_bn, ''), 'হ্যান্ড, শ্যালো ও গভীর নলকূপের সরঞ্জাম') WHERE slug = 'tubewell';

-- The subcategory rows are navigation structure only. They do not create product
-- records or imply that any product is stocked or available.
WITH defaults(category_slug, name, name_bn, slug, icon, sort_order) AS (
    VALUES
    ('oils', 'Diesel Oil', 'ডিজেল অয়েল', 'diesel-oil', '🛢️', 10),
    ('oils', 'Machine Mobil', 'মেশিন মোবিল', 'machine-mobil', '⚙️', 20),
    ('oils', 'Gear Oil', 'গিয়ার অয়েল', 'gear-oil', '🔧', 30),

    ('motors', 'Jet Pumps', 'জেট পাম্প', 'jet-pumps', '💧', 10),
    ('motors', 'Centrifugal Pumps', 'সেন্ট্রিফিউগাল পাম্প', 'centrifugal-pumps', '⚙️', 20),
    ('motors', 'Submersible Pumps', 'সাবমার্সিবল পাম্প', 'submersible-pumps', '⬇️', 30),
    ('motors', 'Electric Motors', 'ইলেকট্রিক মোটর', 'electric-motors', '⚡', 40),

    ('home-kitchen', 'Bathroom & Sanitaryware', 'বাথরুম ও স্যানিটারি পণ্য', 'bathroom-sanitaryware', '🚿', 10),
    ('home-kitchen', 'Kitchen Sinks', 'কিচেন সিঙ্ক', 'kitchen-sinks', '🚰', 20),
    ('home-kitchen', 'Taps & Faucets', 'ট্যাপ ও কল', 'taps-faucets', '🚿', 30),
    ('home-kitchen', 'Gas Stoves & Accessories', 'গ্যাসের চুলা ও আনুষঙ্গিক', 'gas-stoves-accessories', '🔥', 40),
    ('home-kitchen', 'Water Tanks', 'পানির ট্যাংক', 'water-tanks', '🛢️', 50),
    ('home-kitchen', 'Doors & Home Hardware', 'দরজা ও গৃহস্থালি হার্ডওয়্যার', 'doors-home-hardware', '🚪', 60),
    ('home-kitchen', 'Basins & Bathtubs', 'বেসিন ও বাথটাব', 'basins-bathtubs', '🛁', 70),

    ('fittings', 'Plastic / uPVC Elbow', 'প্লাস্টিক / ইউপিভিসি এলবো', 'plastic-elbow', '🔩', 10),
    ('fittings', 'Plastic / uPVC Door Elbow', 'প্লাস্টিক ডোর এলবো', 'plastic-door-elbow', '🔩', 20),
    ('fittings', 'Plastic / uPVC Tee', 'প্লাস্টিক টি', 'plastic-tee', '🔩', 30),
    ('fittings', 'Plastic / uPVC Door Tee', 'প্লাস্টিক ডোর টি', 'plastic-door-tee', '🔩', 40),
    ('fittings', 'Plastic / uPVC Cross', 'প্লাস্টিক ক্রস', 'plastic-cross', '🔩', 50),
    ('fittings', 'Plastic / uPVC Reducer', 'প্লাস্টিক রিডিউসার', 'plastic-reducer', '🔩', 60),
    ('fittings', 'Plastic / uPVC Socket & Union', 'প্লাস্টিক সকেট ও ইউনিয়ন', 'plastic-socket-union', '🔩', 70),
    ('fittings', 'Plastic / uPVC Traps', 'প্লাস্টিক ট্র্যাপ', 'plastic-traps', '🚿', 80),
    ('fittings', 'Plastic / uPVC Y-Tee', 'প্লাস্টিক ওয়াই-টি', 'plastic-y-tee', '🔩', 90),
    ('fittings', 'Plastic Bathroom Cocks & Showers', 'প্লাস্টিক বাথরুম কল ও শাওয়ার', 'plastic-bathroom-cocks-showers', '🚿', 100),
    ('fittings', 'Plastic Connectors & Thread Tape', 'প্লাস্টিক কানেক্টর ও থ্রেড টেপ', 'plastic-connectors-thread-tape', '🧰', 110),

    ('fittings', 'GI Plain Elbow 90°', 'জিআই প্লেইন এলবো ৯০°', 'gi-plain-elbow', '🔩', 210),
    ('fittings', 'GI Plain Tee', 'জিআই প্লেইন টি', 'gi-plain-tee', '🔩', 220),
    ('fittings', 'GI Plain Socket', 'জিআই প্লেইন সকেট', 'gi-plain-socket', '🔩', 230),
    ('fittings', 'GI Union', 'জিআই ইউনিয়ন', 'gi-union', '🔩', 240),
    ('fittings', 'GI Reducer Elbow', 'জিআই রিডিউসার এলবো', 'gi-reducer-elbow', '🔩', 250),
    ('fittings', 'GI Reducer Tee', 'জিআই রিডিউসার টি', 'gi-reducer-tee', '🔩', 260),
    ('fittings', 'GI Reducer Socket', 'জিআই রিডিউসার সকেট', 'gi-reducer-socket', '🔩', 270),
    ('fittings', 'GI Plain Cross', 'জিআই প্লেইন ক্রস', 'gi-plain-cross', '🔩', 280),
    ('fittings', 'GI Nipple', 'জিআই নিপল', 'gi-nipple', '🔩', 290),
    ('fittings', 'GI Plug & Cap', 'জিআই প্লাগ ও ক্যাপ', 'gi-plug-cap', '🔩', 300),

    ('pipes', 'PVC / uPVC Pressure Pipes', 'পিভিসি / ইউপিভিসি প্রেসার পাইপ', 'pvc-upvc-pressure-pipes', '🔵', 10),
    ('pipes', 'HDPE Pipes', 'এইচডিপিই পাইপ', 'hdpe-pipes', '🟢', 20),
    ('pipes', 'GI / MS Metal Pipes', 'জিআই / এমএস মেটাল পাইপ', 'gi-ms-metal-pipes', '🔩', 30),
    ('pipes', 'Hose & Flexible Pipes', 'হোস ও ফ্লেক্সিবল পাইপ', 'hose-flexible-pipes', '🌊', 40),

    ('tubewell', 'Hand Tubewells', 'হ্যান্ড নলকূপ', 'hand-tubewells', '🤲', 10),
    ('tubewell', 'Shallow Tubewells', 'শ্যালো নলকূপ', 'shallow-tubewells', '💧', 20),
    ('tubewell', 'Deep Tubewells', 'গভীর নলকূপ', 'deep-tubewells', '⬇️', 30),
    ('tubewell', 'Tubewell Parts & Accessories', 'নলকূপের যন্ত্রাংশ ও আনুষঙ্গিক', 'tubewell-parts-accessories', '🔧', 40)
)
INSERT INTO subcategories (category_id, name, name_bn, slug, icon, sort_order, is_active)
SELECT c.id, d.name, d.name_bn, d.slug, d.icon, d.sort_order, TRUE
FROM defaults d
JOIN categories c ON c.slug = d.category_slug
ON CONFLICT (category_id, slug) DO NOTHING;

COMMIT;
