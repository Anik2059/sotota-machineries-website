-- Sotota Machineries local FAQ coverage patch (2026-12-30).

-- Data-only, idempotent inserts. Does not modify products, stock, orders, bookings or existing admin Q&As.

BEGIN;

INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'What product categories can I find at M/s Sotota Machineries?', 'The website''s main product sections cover diesel engines and salo/shallow machines; power tillers and mini power tillers; generators; jet, centrifugal and submersible pumps; electric and vibrator motors; diesel engine and gear oils; home and kitchen items; plastic/uPVC and GI fittings; PVC/uPVC/HDPE pipes; and tubewells. These are category groups, not a promise that every model is currently in stock. Exact models and availability must be checked against the live Sotota catalogue or confirmed by the shop.', 'en', 'product category categories machinery agricultural products diesel engine salo shallow machine power tiller generator jet centrifugal submersible pump electric vibrator motor diesel oil gear oil home kitchen plastic uPVC GI fitting PVC HDPE pipe tubewell', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('What product categories can I find at M/s Sotota Machineries?'));

INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'মেসার্স সততা মেশিনারিজে কী কী ধরনের পণ্য পাওয়া যায়?', 'ওয়েবসাইটের প্রধান পণ্য বিভাগগুলো হলো: ডিজেল ইঞ্জিন ও স্যালো/শ্যালো মেশিন, পাওয়ার টিলার ও মিনি পাওয়ার টিলার, জেনারেটর, জেট/সেন্ট্রিফিউগাল/সাবমার্সিবল পাম্প, ইলেকট্রিক ও ভাইব্রেটর মোটর, ডিজেল ইঞ্জিন অয়েল ও গিয়ার অয়েল, হোম ও কিচেন পণ্য, প্লাস্টিক/uPVC ও GI ফিটিংস, PVC/uPVC/HDPE পাইপ এবং টিউবওয়েল। এগুলো পণ্যের বিভাগ; প্রতিটি নির্দিষ্ট মডেলের বর্তমান স্টক আলাদাভাবে যাচাই করতে হবে।', 'bn', 'পণ্য বিভাগ কী কী পণ্য যন্ত্রপাতি ডিজেল ইঞ্জিন স্যালো শ্যালো মেশিন পাওয়ার টিলার জেনারেটর পাম্প মোটর তেল হোম কিচেন ফিটিংস পাইপ টিউবওয়েল', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('মেসার্স সততা মেশিনারিজে কী কী ধরনের পণ্য পাওয়া যায়?'));

INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'I have a few bighas of farmland. Which irrigation pump should I choose?', 'Land area alone is not enough to size an irrigation pump safely. Please share the water source (pond/canal/river, shallow well or deep bore), approximate water depth and delivery height/distance, plus your power supply (single-phase, three-phase or diesel) and pipe size. A technician should match the required flow and total head to a verified pump curve before selecting a model. This does not confirm current stock.', 'en', 'bigha bighas acres farmland agricultural irrigation pump choose select water source water depth land flow head pipe size delivery height distance power single phase three phase diesel', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('I have a few bighas of farmland. Which irrigation pump should I choose?'));

INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'আমার কয়েক বিঘা জমির জন্য কোন সেচ পাম্প বেছে নেব?', 'শুধু জমির পরিমাণ দেখে সঠিক সেচ পাম্প নির্ধারণ করা যায় না। পানির উৎস (পুকুর/খাল/নদী, অগভীর কূপ নাকি গভীর বোর), পানির গভীরতা এবং পানি কত দূরে বা কত উঁচুতে নিতে হবে তা জানান। আপনার বিদ্যুৎ সিঙ্গেল-ফেজ, থ্রি-ফেজ নাকি ডিজেল—এবং পাইপের মাপও জানান। চূড়ান্ত মডেল flow ও total head মিলিয়ে টেকনিশিয়ানকে যাচাই করতে হবে।', 'bn', 'বিঘা জমি কৃষি সেচ পাম্প কোন পাম্প পানির উৎস গভীরতা পানি দূরত্ব উচ্চতা পাইপ বিদ্যুৎ সিঙ্গেল ফেজ থ্রি ফেজ ডিজেল', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('আমার কয়েক বিঘা জমির জন্য কোন সেচ পাম্প বেছে নেব?'));

INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'What does horsepower mean when choosing a diesel engine?', 'Horsepower (HP) is a rating of an engine''s mechanical power output at a specified speed. It does not by itself tell us whether an engine will safely drive a particular pump or machine. The connected load, required RPM, coupling/shaft arrangement, cooling and duty cycle must be checked together. Share the pump/machine make and model or nameplate and the required RPM; a technician should verify the match. This is guidance, not a model or stock confirmation.', 'en', 'horsepower HP diesel engine power output RPM coupling shaft pump machine load cooling duty cycle engine selection irrigation', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('What does horsepower mean when choosing a diesel engine?'));

INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'ডিজেল ইঞ্জিন বাছাইয়ের সময় হর্সপাওয়ার বলতে কী বোঝায়?', 'HP বা হর্সপাওয়ার হলো নির্দিষ্ট RPM-এ ইঞ্জিনের যান্ত্রিক শক্তি দেওয়ার একটি রেটিং। শুধু HP দেখে কোন ইঞ্জিন নির্দিষ্ট পাম্প বা মেশিন চালাতে পারবে তা নিশ্চিত করা যায় না। সংযুক্ত লোড, প্রয়োজনীয় RPM, কাপলিং/শ্যাফট, কুলিং ও কতক্ষণ চালানো হবে—সব মিলিয়ে যাচাই করতে হয়। পাম্প/মেশিনের মডেল বা নেমপ্লেট এবং দরকারি RPM জানান; টেকনিশিয়ানকে মিলিয়ে নিতে হবে।', 'bn', 'হর্সপাওয়ার HP ডিজেল ইঞ্জিন ক্ষমতা RPM কাপলিং শ্যাফট পাম্প মেশিন লোড কুলিং সেচ', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('ডিজেল ইঞ্জিন বাছাইয়ের সময় হর্সপাওয়ার বলতে কী বোঝায়?'));

INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'How should I compare RFL, Gazi, ACI, LEO, ORIX, JD and CBM water pumps?', 'A brand name alone is not enough to rank these pumps. Compare exact models for the same duty: the pump curve at the required flow and total head, motor HP/voltage/phase, suction and delivery sizes, body and impeller material, protection features, and written warranty/service support. Manufacturer catalogues are references only and do not confirm Sotota stock or dealership. Share your water source, depth and intended use so the relevant model specifications can be checked.', 'en', 'compare pump brands RFL Gazi ACI LEO ORIX JD CBM water pump differences flow head pump curve HP voltage phase suction delivery material impeller warranty service', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('How should I compare RFL, Gazi, ACI, LEO, ORIX, JD and CBM water pumps?'));

INSERT INTO knowledge_qas (question, answer, language, tags, is_active)
SELECT 'RFL, Gazi, ACI, LEO, ORIX, JD ও CBM পাম্প কীভাবে তুলনা করব?', 'শুধু ব্র্যান্ডের নাম দেখে কোন পাম্প ভালো তা নির্ধারণ করা যায় না। একই কাজের জন্য নির্দিষ্ট মডেলের flow ও total head pump curve, মোটরের HP/ভোল্টেজ/ফেজ, suction ও delivery size, body ও impeller-এর উপাদান, protection এবং লিখিত warranty/service support তুলনা করুন। প্রস্তুতকারকের ক্যাটালগ সততা মেশিনারিজের স্টক বা ডিলারশিপ নিশ্চিত করে না। আপনার পানির উৎস, গভীরতা ও ব্যবহারের উদ্দেশ্য জানান।', 'bn', 'RFL Gazi ACI LEO ORIX JD CBM পাম্প তুলনা পার্থক্য flow head HP ভোল্টেজ ফেজ পাইপ ইমপেলার উপাদান warranty service', TRUE
WHERE NOT EXISTS (SELECT 1 FROM knowledge_qas WHERE lower(question) = lower('RFL, Gazi, ACI, LEO, ORIX, JD ও CBM পাম্প কীভাবে তুলনা করব?'));

COMMIT;
