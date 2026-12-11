### Relation to the LOINC answer lists

The WHOQOL-BREF items carry LOINC item codes (98918-6 … 98943-4, see the [Questionnaire](Questionnaire-WhoQolBrefQuestionnaire.html)). LOINC also defines WHOQOL-specific answer lists for these items. PreNUDGE keeps its own codes, because the score calculation reads the numeric value from the code (e.g. `S4` → 4) and the German display texts follow the official German version of the WHOQOL-BREF ([WHO](https://www.who.int/tools/whoqol/whoqol-bref)). The table documents how the codes correspond; no ConceptMap is provided.

| PreNUDGE scale | Items | LOINC answer list | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|---|
| Q (quality) | Q1 | [LL6071-6](https://loinc.org/LL6071-6) | LA9615-1 | LA8969-3 | LA32716-5 | LA8967-7 | LA13913-1 |
| Q (quality) | Q15 | see note 2 | | | | | |
| S (satisfaction) | Q2, Q16–Q25 | [LL6072-4](https://loinc.org/LL6072-4) | LA14638-3 | LA29496-9 | LA31733-1 | LA29495-1 | LA14642-5 |
| I (intensity) | Q3–Q6 | [LL6073-2](https://loinc.org/LL6073-2) | LA6568-5 | LA13940-4 | LA14467-7 | LA13914-9 | LA32688-6 |
| I (intensity) | Q7–Q9 | [LL6074-0](https://loinc.org/LL6074-0) | LA6568-5 | LA13940-4 | LA14467-7 | LA13914-9 | LA14868-6 |
| C (capacity) | Q10–Q14 | [LL6058-3](https://loinc.org/LL6058-3) | LA6568-5 | LA13940-4 | LA13939-6 | LA13938-8 | LA13937-0 |
| F (frequency) | Q26 | [LL6077-3](https://loinc.org/LL6077-3) | LA6270-8 | LA32689-4 | LA32690-2 | LA14985-8 | LA9933-8 |

Column 1–5 is the PreNUDGE code with that number, e.g. `S1` "Sehr unzufrieden" = LA14638-3 "Very dissatisfied".

Notes:

1. **Intensity:** LOINC splits the PreNUDGE scale I into two lists that differ only in answer 5 ("An extreme amount" for Q3–Q6, "Extremely" for Q7–Q9). The LOINC code for `I5` therefore depends on the item.
2. **Q15** ("Wie gut können Sie sich fortbewegen?"): the WHOQOL-BREF uses the quality scale (very poor … very good), as in the German version and in this IG. LOINC assigns LL6058-3 (not at all … completely) to 98932-7, which does not match the instrument. The quality answers of LL6071-6 would correspond, but LOINC does not assign that list to Q15.
3. Besides the WHOQOL-specific lists above, LOINC assigns a second, generic answer list to each item (e.g. LL5813-2, LL5657-3, LL3193-1, LL6005-4). These do not match the WHOQOL-BREF answer options.
