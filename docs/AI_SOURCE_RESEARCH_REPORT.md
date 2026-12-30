# Sotota Machineries — AI Source Research Report

**Research snapshot:** 30 December 2026
**Prepared for:** M/s Sotota Machineries (মেসার্স সততা মেশিনারিজ)
**Purpose:** Populate a source-linked reference corpus for the Groq → Gemini → Local FAQ assistant.

## 1. Corpus inventory

The current seed file contains:

- **72 source links** registered for traceability.
- **38 knowledge documents**, including owner-provided policies, manufacturer references, and public shop information.
- **44 bilingual/local FAQ pairs** for deterministic answers when external providers are unavailable.

These are knowledge records only. They do not insert products into the Sotota inventory table, create stock, establish a dealership, or establish a retail price.

## 2. Researched manufacturer and catalogue sources

### ACI Motors — engines and pumps

Public pages reviewed:

- [Agricultural machinery catalogue](https://acimotors-bd.com/products/agricultural-machineries)
- [Diesel engine range](https://acimotors-bd.com/products/agricultural-machineries/diesel-engine)
- [ACI EM 190](https://acimotors-bd.com/products/agricultural-machineries/diesel-engine/aci-em-190)
- [ACI EM 190 NL](https://acimotors-bd.com/products/agricultural-machineries/diesel-engine/aci-em-190-nl)
- [ACI S 1100 DF](https://acimotors-bd.com/products/agricultural-machineries/diesel-engine/s-1100-df)
- [ACI Water Pump catalogue](https://acimotors-bd.com/products/agricultural-machineries/aci-pump)
- [ACI 2-inch and 3-inch submersible pumps](https://acimotors-bd.com/products/agricultural-machineries/aci-pump/2-and-3-submersible-pump)
- [ACI solar submersible pumps](https://acimotors-bd.com/products/agricultural-machineries/aci-pump/solar-submersible-pump)
- [ACI 5-inch and 6-inch submersible pumps](https://acimotors-bd.com/products/agricultural-machineries/aci-pump/5-and-6-submersible-pump)
- [ACI CRI industrial/irrigation submersible pumps](https://acimotors-bd.com/products/agricultural-machineries/aci-pump/cri-submersible-pump)
- [ACI power-pump brochure](https://acimotors-bd.com/assets/files/brochure/power-pump.pdf)

The curated reference notes include selected ACI diesel-engine categories and use cases, and selected pump models with well/discharge sizes and published horsepower. The assistant must request the exact model sheet/curve for flow, head, phase, voltage, cable and duty. Horsepower alone is not enough to size a pump or select an engine.

Examples visible on ACI's current public pages include the EM 190 and S 1100 DF diesel-engine pages; ACI's water-pump categories include surface jet/peripheral, irrigation, centrifugal, solar submersible, multiple submersible well-size groups, CRI industrial/irrigation, and drainage pumps. These are catalogue examples, not Sotota stock. See [ACI EM 190](https://acimotors-bd.com/products/agricultural-machineries/diesel-engine/aci-em-190), [ACI S 1100 DF](https://acimotors-bd.com/products/agricultural-machineries/diesel-engine/s-1100-df), and the [ACI pump catalogue](https://acimotors-bd.com/products/agricultural-machineries/aci-pump).

### RFL — pumps, pipes and fittings

Reviewed public catalogue areas:

- [RFL pump catalogue](https://rflbd.com/category/building-materials/pump)
- [RFL XPART XAHm 5A surface pump](https://rflbd.com/product/pump/xpart-water-pump-xahm-5a)
- [RFL pipe portfolio](https://rflbd.com/category/building-materials/pipe)
- [RFL pipe accessories](https://rflbd.com/category/building-materials/pipe-accessories)
- [GI reducer tee](https://rflbd.com/product/gi-fittings/gi-reducer-tee)
- [GI nipple](https://rflbd.com/product/gi-fittings/gi-nipple)
- [GI plain tee](https://rflbd.com/product/gi-fittings/gi-plain-tee)
- [RFL HDPE catalogue](https://www.rflbd.com/catalogue-download/51#page=18)

The source notes capture RFL pipe families (PVC/uPVC, cPVC, PPR, hose, SWR, conduit and metal-pipe families), plastic accessories and GI threaded fitting examples. The HDPE catalogue was manually reviewed for electrofusion and butt-fusion fitting families, including couplings, elbows, reducers, tees, reducing tees, stub ends/flanges and fabricated fittings. The assistant must check material, nominal size, pressure class/SDR, thread and joint method before suggesting a fitting. Incompatible materials must not be treated as interchangeable.

### Gazi Pumps

- [Gazi pump catalogue](https://gazipumps.com/static/gazi_p.php)
- [QB 60-1 / QB 80-1 model page](https://www.gazipumps.com/static/qb_60-80.php)

The corpus records Gazi's visible categories (peripheral, jet, deep-well jet, CP/single-impeller, centrifugal, low-lift, submersible and drainage groups) and selected QB 60-1/QB 80-1 application/material/electrical references. Any voltage or liquid-temperature figure is model-specific and must be rechecked against the current model sheet. Gazi warranty language is not Sotota warranty language.

### LEO Pump

- [LEO product centre](https://leowaterpump.com/product-center/)
- [LEO domestic pumps](https://leowaterpump.com/product-category/domestic-pumps/)

The source notes map domestic and commercial families, including clean-water, jet, lawn/irrigation, pump-and-tank, booster, sewage, sump, swimming-pool, centrifugal, circulation, multistage, inline and submersible/sewage groups. The taxonomy helps identify what a customer means; it does not give enough information to make a model-specific selection without the current curve and duty point.

### Madina Polymer / Madina Pump

- [Madina pump catalogue page](https://madina.co/Products/madina-polymer-industries-ltd/madina-pump)

Public examples include self-priming jet, centrifugal/irrigation, peripheral and submersible model families. Selected model names and HP categories are stored as external reference examples only. The current catalogue/curve is required for final technical advice.

### D-Swan

- [D-Swan official site](https://www.dswan.com.bd/)

The reviewed navigation exposes household, industrial and agricultural/irrigation pumps, induction motor families (Y2, YC, explosion-proof and YCT), foot/ball valves and magnetic pumps. Product navigation does not establish detailed performance specifications, local availability or a Sotota dealership.

### Changfa

- [Changfa diesel engines](https://en.changfanz.com/DieselEngine.html)
- [Changfa generator sets](https://en.changfanz.com/GeneratorSet.html)

The curated taxonomy includes diesel engine families, generator sets (including open-frame/silent small-power, high-power and diesel water-pump generator sets), tractors, tillers/rotary tillers, harvesters and transplanters. Exact generator sizing must be based on load, starting current, phase, voltage and the specific datasheet.

### ORIX

- [ORIX Waterworks](https://orixbd.com/Waterworks.html)

Used only as a brand and pump-family reference. The reviewed page identifies pump categories but did not provide enough verified model specifications for detailed selection.

### Pedrollo in Bangladesh

- [PNL Holdings Pedrollo page](https://www.pnlholdings.com/pedrollo/)

The page presents domestic, agricultural and industrial/commercial families and example families such as PQA, PQ, HF, 2CP and HR. **Sotota owner policy overrides any distributor wording: Pedrollo is pre-order only.** The assistant must never claim regular shelf stock, quote an advance amount, guarantee delivery or transfer another seller's warranty terms to Sotota.

The local `pedrollo.com.bd` domain presented unrelated third-party navigation during this research review. Its older product pages have been disabled in the seed corpus pending manual source verification.

### Lubricant education

- [Perkins: understanding diesel engine oil](https://www.perkins.com/en_GB/aftermarket/maintenance/consumables-for-engines/diesel-engine-oil/understanding-engine-oil.html)
- [Phillips 66 equipment maintenance guide](https://www.phillips66lubricants.com/enginemaintenanceguide/)
- [Castrol gear-oil guide](https://www.castrol.com/en/global/corporate/products/energy/power-generation/gear.html)

The knowledge notes distinguish diesel engine oil from gear oil and warn against using gear oil as an engine starting fluid or putting it in the crankcase without an explicit equipment-manual instruction. “Mobil oil” may refer to a brand; “machine oil” is ambiguous. The assistant must ask which machine and lubrication compartment is involved and must not guess a viscosity/API/ISO grade.

## 3. Sources requiring owner-provided material or manual review

- **Facebook pages/posts:** The supplied list includes the Sotota page, Molla Machinery, Amanat Machinery, Gazi Pumps, RFL Water Pump, LEO Pump, DAFU, PumpmanUSA, JD Water Pump, A1 Polymer, ORIX, Madina Polymer, D-Swan, Pump House, and other local seller pages/posts. They were not scraped because most are login-gated or block automated access. No login wall was bypassed. Their source links are retained with `manual_review_required` status.
- **CBM and Molla Group:** The sites could not be reliably retrieved during this pass. Current brochures, product catalogues or owner-provided exports are needed before exact facts are imported.
- **DAFU, Agro-BD, Rashid Enterprise and retailer pages:** Some pages exposed only category or limited product-family data. Exact model specifications need a current manufacturer sheet.
- **PumpmanUSA, JD, Habib Motors and Shimge:** Detailed current catalogue tables were not reliably retrieved in this pass.
- **PDF material:** The RFL HDPE catalogue pages were reviewed manually. Other PDFs should be uploaded through the admin knowledge studio after owner review. Scanned images need human review/OCR before approval.

## 4. Trust and sales-safety policy

1. External manufacturers' pages are not Sotota inventory records.
2. No prices or monetary quotes are imported into this knowledge corpus.
3. Never infer stock, dealership, warranty or after-sales support from another company's page.
4. Pedrollo remains pre-order only under owner policy; YC 15–30 HP is limited-stock/pre-book subject to shop confirmation.
5. Pump selection requires source depth, head, flow, pipe, bore/well size, power and installation details. Do not recommend by HP alone.
6. Verify current exact model documentation before giving a precise specification.
7. No customer PII, private order data or transcript data is sent to unpaid Gemini requests.

## 5. What still needs to be done

This corpus is prepared in `backend/data/ai_knowledge_seed.json` and the idempotent SQL import file `backend/data/AI_KNOWLEDGE_IMPORT_2026-12-30.sql`. It must be loaded into the Neon backup branch first, checked, and then loaded into production. After import, test questions in English, Bangla and Banglish with Groq, Gemini and the local FAQ fallback. The admin must review new/updated knowledge over time as manufacturer catalogues change.
