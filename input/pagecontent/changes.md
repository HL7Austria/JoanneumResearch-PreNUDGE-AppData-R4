This page lists the changes of each release of this IG. Questionnaires have their own versions, see [Questionnaire Versions](questionnaire-versions.html). The issue numbers refer to the [GitHub repository](https://github.com/HL7Austria/JoanneumResearch-PreNUDGE-AppData-R4/issues).

### Mapped observations (secondary use)

For secondary users of the data (for example AIT): these observations, which the server derives from a `QuestionnaireResponse` by StructureMap, changed between IG 0.1.0 and 0.1.1. Data providers do not send them. The rules are in `input/maps/rules.json`.

| Topic | Change of the derived observation |
|---|---|
| Alcohol | Estimated average number of drinks per day over the last 12 months, calculated from the frequency and the new answer on drinks per drinking day (LOINC 74013-4). |
| BMI | Calculated from body height and weight and rounded to one decimal (kg/m2). A value is created only for a height of 50 to 250 cm and a weight of 20 to 300 kg. |
| Education | Six ISCED groups (`isced-1` ... `isced-6-8`). The former 3a, 3b and 3c are one group `isced-3`. |
| Quality of life | LOINC panel 98917-8 with the WHO scores for the four domains and for the items Q1 and Q2 (0 to 100). |
| Sleep quality | Satisfaction with sleep in the last 2 weeks (LOINC 98933-5, answers LA14638-3, LA29496-9, LA31733-1, LA29495-1, LA14642-5) instead of PROMIS sleep quality (LOINC 61987-4). |
| Stress | BDSST total score (0 to 40, calculated by the server) in the profile `at-prenudge-bdsst-score-observation`. The PSS-4 and PSS-10 observations and the WORK-SoC observation no longer exist. |
| Physical activity | Minutes of moderate and vigorous activity with LOINC 101689-8 and 101690-6. |
| Nutrition | Fruit and vegetable portions for every frequency except "never". Answers on fatty, sugary and salty foods and "don't know" / "no answer" are mapped now. |
| Sleep duration | `effectiveDateTime` is taken from `authored`. |

A questionnaire answer that cannot be mapped (changed `linkId` or answer code) yields an observation with `dataAbsentReason = unknown`.

### 0.1.1 (2026-12-15)

**Questionnaires and versioning**
- Every questionnaire carries its own version, independent of the IG version. All questionnaires start at **0.9.0**. A QuestionnaireResponse references `url|version`. The profile [AT PreNUDGE Questionnaire Response](StructureDefinition-at-prenudge-questionnaireresponse.html) checks this with the invariant `at-prenudge-qr-versioned` (warning). New page [Questionnaire Versions](questionnaire-versions.html) (#72).
- The answer ValueSets of the alcohol use and blood glucose questionnaires carry a precomputed expansion with the German texts, so the forms render without a terminology server (#84).
- EHIS-PAQ Q7 and Q9: `required` removed from group items, which LHC-Forms could not complete (#70).

**Health Profile**
- New code systems [Health Profile Categories](CodeSystem-prenudge-hp-category.html) and [Health Profile Indicators](CodeSystem-prenudge-hp-observation.html), generated from the PreNUDGE Health Profile. Every narrow observation profile and every questionnaire states its category and indicator in `useContext`. The home page shows an overview table (#76).

**Measurements**
- **Quality of life (WHOQOL-BREF):** LOINC panel 98917-8 and its item codes. Scores follow the WHO scoring: four domains and the items Q1 and Q2 on 0–100. Four item texts follow the official German version (#38).
- **Sleep:** WHOQOL-BREF Q16 is stored as "satisfaction with sleep in the last 2 weeks" (LOINC 98933-5) instead of PROMIS sleep quality (#29). The StructureMap of the standalone sleep quality questionnaire is parsed by the IG Publisher again (#78). Sleep duration from the questionnaire gets `effectiveDateTime` from `authored` (#73).
- **Stress:** PSS-4 and PSS-10 replaced by the Brief Daily Stressors Screening Tool (BDSST). The score is calculated by the platform (#56).
- **Physical activity:** minutes of moderate and vigorous activity coded with LOINC 101689-8 / 101690-6 (#39). Walking for transport and steps per day are separated (#24). Muscle strengthening has the answer "never or less than once a week" (= 0) (#28).
- **Alcohol:** an additional question on drinks per drinking day. The observation is the estimated average number of drinks per day over the last 12 months (#27).
- **Nutrition:** questions follow the Austrian dietary recommendations ("typical day" / "typical week"). Fix: the answers on fatty, sugary and salty foods and "don't know" / "no answer" were not mapped (#26).
- **Education:** six ISCED groups of Statistik Austria (#69).
- **BMI:** questionnaire with body height and weight, BMI calculated by the StructureMap and rounded to one decimal (#16).
- **Depression screening:** PHQ-2 removed, Whooley questions kept for now (#25).
- **Devices:** automated observations document the device, including `Device.version` (#31).

**Build and documentation**
- `input/maps/rules.json` documents which StructureMaps apply to which questionnaire (#75).
- CI: build for pull requests and with `-trust-template` (#53), manual runs and deployment of `develop` on push (#57), removal of stale branch previews from the Pages repository (#80), check of questionnaire versions.
