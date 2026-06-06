---
name: TR-DE corridor eligibility thresholds confirmed against sources (2026-04-25)
description: Concrete numerical/categorical thresholds load-bearing for the TR-DE pathways' eligibility DSL, traced to specific corpus pages
type: project
---

Confirmed thresholds extracted from `backend/app/ingestion/corpus/tr_de/` on 2026-04-25 while proposing the initial dimension/predicate registry. Use these to anchor candidate vocabulary discussions and to sanity-check LLM extractions against authoritative figures.

**EU Blue Card (§18g)** — miig-eu-blue-card confirms; bamf-eu-blue-card corroborates:
- Standard min gross annual salary: €50,700 (2026)
- Shortage occupation / entry-level min gross annual salary: €45,934.20 (2026)
- IT specialists clause: 3 of last 7 years professional experience can substitute for formal qualification
- Settlement permit qualification period: 33 months default, 21 months with German B1

**Skilled Worker Visa (§18a/§18b)** — miig-skilled-worker-visa:
- Over-45 first-time-entrant min gross annual salary: €55,770 (2026), or proof of adequate pension provision
- Qualification must be recognised in Germany or comparable to a German academic qualification
- Regulated professions require licence to practise

**Opportunity Card (§20a, Chancenkarte)** — miig-opportunity-card:
- Threshold to qualify via points: at least 6 points
- Blocked-account minimum: €1,091 net per month (2026) — or declaration of commitment
- Language entry req: A1 German OR B2 English (CEFR)
- Age bands: <=35 → 2 points (until 35th birthday); 35–40 → 1 point
- Work-experience tiers: 2 yrs in last 5 → points; 5 yrs in last 7 → 3 points
- Previous-stay: 6+ months legal residence in last 5 yrs → 1 point
- Vocational qualification must be 2+ years training; ANABIN positive result OR Statement of Comparability required

**Family reunification** — bamf-family-reunification: spouses, registered partners, parents, minor unmarried children. Subsistence and living space conditions named. (A1 spousal-language requirement is the historical baseline, but recent §30 case law has been litigated — flag for legal review.)

**Asylum (AsylG / §16a)** — bamf-asylum: rights-based, eligibility predicate is "fled persecution" + Convention/subsidiary protection categories. Not amenable to numeric thresholds; the eligibility DSL should treat asylum routing as a separate node, not a salary-style filter.

**ARB 1/80** — Turkey-specific overlay, NOT in giid-aufenthg TOC because it derives from EEC-Turkey Association Council Decision, applied via case law. Questionnaire-level proxy is "1+ year continuous legal employment with same DE employer under Turkish nationality" (Article 6 ARB 1/80). Will need legal-domain expert review before promoting to core.

**Why these matter:** These are the load-bearing numerical and CEFR thresholds the LLM extractor will need to capture from each pathway. Mismatches between extracted values and these confirmed figures (e.g. extractor says €45,300 instead of €45,934.20) signal extraction drift and should fail validation.
