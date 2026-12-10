CodeSystem: WHOQOLBrefScore
Id: whoqol-bref-score
Title: "AT PreNUDGE WHOQOL-BREF Scores"
Description: "PreNUDGE codes for WHOQOL-BREF scores that have no standard code. Q1 and Q2 transformed to 0–100 correspond to the variables f1b and f2b of the WHO scoring syntax. LOINC 98918-6 and 98919-4 code the ordinal answers (1–5), not the transformed scores, and are therefore not used here."
* ^url = "https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/whoqol-bref-score"
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* #q1-score "Q1 overall quality of life (0–100)" "WHOQOL-BREF Q1 (G1) transformed to 0–100: (Q1 − 1) × 25. WHO scoring syntax variable f1b."
* #q2-score "Q2 satisfaction with health (0–100)" "WHOQOL-BREF Q2 (G4) transformed to 0–100: (Q2 − 1) × 25. WHO scoring syntax variable f2b."
