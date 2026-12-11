CodeSystem: WHOQOLBrefScore
Id: whoqol-bref-score
Title: "AT PreNUDGE WHOQOL-BREF Scores"
Description: "PreNUDGE codes for WHOQOL-BREF scores that have no standard code. Q1 and Q2 transformed to 0–100 correspond to the variables f1b and f2b of the WHO scoring syntax (https://www.who.int/tools/whoqol/whoqol-bref). The property loinc-item names the LOINC code of the underlying item. That LOINC code covers the ordinal answer (1–5), not the transformed score, and is therefore not used as the score code."
* ^url = "https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/whoqol-bref-score"
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* ^property[+].code = #loinc-item
* ^property[=].type = #Coding
* ^property[=].description = "LOINC code of the WHOQOL-BREF item the score is derived from (codes the ordinal answer 1–5)."
* #q1-score "Q1 overall quality of life (0–100)" "WHOQOL-BREF Q1 (G1) transformed to 0–100: (Q1 − 1) × 25. WHO scoring syntax variable f1b. Derived from LOINC 98918-6 \"Quality of life in last 2 weeks\"."
  * ^property[+].code = #loinc-item
  * ^property[=].valueCoding = http://loinc.org#98918-6 "Quality of life in last 2 weeks"
* #q2-score "Q2 satisfaction with health (0–100)" "WHOQOL-BREF Q2 (G4) transformed to 0–100: (Q2 − 1) × 25. WHO scoring syntax variable f2b. Derived from LOINC 98919-4 \"Satisfaction with health in last 2 weeks\"."
  * ^property[+].code = #loinc-item
  * ^property[=].valueCoding = http://loinc.org#98919-4 "Satisfaction with health in last 2 weeks"
