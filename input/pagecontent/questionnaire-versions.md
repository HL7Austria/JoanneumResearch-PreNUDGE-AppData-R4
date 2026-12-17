Every questionnaire of this IG carries its **own version**, independent of the IG version. A QuestionnaireResponse references the answered questionnaire **with its version**:

```
"questionnaire": "https://fhir.hl7.at/prenudge/appdata/r4/Questionnaire/WhoQolBrefQuestionnaire|0.9.0"
```

The profile [AT PreNUDGE Questionnaire Response](StructureDefinition-at-prenudge-questionnaireresponse.html) checks this with the invariant `at-prenudge-qr-versioned`. For now it is a warning. It becomes an error once all data providers send `url|version`. Responses without a version are treated as "version unknown".

### Current versions

{% include questionnaire-version-table.md %}

### Versioning rules

A questionnaire keeps its canonical URL. Its version follows [semantic versioning](https://semver.org/):

- **Patch** (0.9.0 → 0.9.1): typos and wording without a change of meaning.
- **Minor** (0.9.0 → 0.10.0): new optional questions, additional answer options, changed help texts. Any change that requires a change of the StructureMap is at least minor.
- **Major** (0.9.0 → 1.0.0): changed or removed `linkId`s, changed item types, new required questions, removed answer codes, changed meaning, scale or scoring, changed `enableWhen` logic that alters which questions are asked.

A new canonical URL is used only for a different instrument.

All questionnaires start at **0.9.0**. Version 1.0.0 follows once the content is agreed with the medical partners.

Older versions are not kept as separate files in this IG. They remain available in the published IG packages, in the Git history and on the PreNUDGE FHIR server, which keeps every installed version of a questionnaire.

The build checks that a questionnaire whose content changed has a higher version and that the examples reference the current version (`scripts/questionnaire_versions.py`).

### Changes for data providers (IG 0.1.0 to questionnaires 0.9.0)

IG 0.1.0 had no questionnaire versions. With IG 0.1.1 all questionnaires start at **0.9.0**. This list shows what changed in the questionnaires between the two. Items that do not appear here did not change. It only concerns what an app sends as `QuestionnaireResponse`. The observations that the server derives from it are listed on [Changes](changes.html#mapped-observations-secondary-use).

| Questionnaire | Change |
|---|---|
| AlcoholUseQuestionnaire | New required item `alcohol-drinks-per-drinking-day` (choice), asked when the person drinks alcohol (`enableWhen`). New optional comment item `alcohol-quantity-comment`. Text of `alcohol-frequency` now says "in den letzten zwölf Monaten". |
| BdsstQuestionnaire | **New.** Brief Daily Stressors Screening Tool (10 items, answers 0 to 4). The platform calculates the score, a total sent by the app is ignored. Replaces Pss4Questionnaire and Pss10Questionnaire. |
| Pss4Questionnaire, Pss10Questionnaire | **Removed**, replaced by BDSST. |
| WorkSocQuestionnaire | **Removed.** The Work Ability Index is used instead (health profile issue 20). |
| BmiQuestionnaire | Item `bmi-kg-m2` removed: the server calculates the BMI from height and weight. Texts of `height-cm` and `weight-kg` changed. |
| EducationQuestionnaire | Six ISCED groups (`isced-1`, `isced-2`, `isced-3`, `isced-4`, `isced-5`, `isced-6-8`). `isced-3a`, `isced-3b` and `isced-3c` are replaced by `isced-3`. Question text changed. |
| EhisPaqMuscleStrengtheningQuestionnaire | New answer `activity-never-or-rarely` for Q8 ("never or less than once a week"). |
| EhisPaqPhysicalActivityQuestionnaire, EhisPaqSittingHoursQuestionnaire | `required` removed from the group items Q7 and Q9. |
| NutritionFruitVegetableQuestionnaire | DH2 and DH4 are asked for every frequency except "never" (`enableWhen` with `enableBehavior = any`). Texts of DH2 and DH4 changed. |
| NutritionSugarSaltyQuestionnaire | Text of DH6 changed. |
| SleepQualityQuestionnaire | New display item `recall-period` ("last two weeks"), it has no answer. |
| WhoQolBrefQuestionnaire | New items `q1-score` and `q2-score` (decimal, 0 to 100). Texts of Q5, Q6, Q9 and Q13 follow the official German version. |
| WhooleyQuestionnaire | Text of the group item `whooley` changed. |
| BloodGlucose, MuscleStrengtheningQuantity, SleepDuration, SmokingStatus, StepCountEhisPaq, StepCountQuantity, WorkAbilityIndex | No item changes. |

#### Rules for data providers

- Send `questionnaire` as `url|version`, for example `...Questionnaire/AlcoholUseQuestionnaire|0.9.0`.
- The `text` of an item must be exactly the text of the questionnaire, otherwise the server rejects the response. If in doubt, leave `text` out.
- Questions that are required and enabled by `enableWhen` must be answered. Required groups need answers for their required items.
- Send only the `QuestionnaireResponse`. The server creates the derived observations (StructureMaps), the app does not send them.
- The server validates every response when it is stored and rejects an invalid one with an error message (HTTP 422). To test without storing, use `POST [base]/QuestionnaireResponse/$validate` (optional).

#### Profiles, questionnaires and older versions on the server

- **Profiles:** declare a profile in `meta.profile` **without a version** (the plain canonical URL, as in the examples). The server validates against the most recently installed version of the profile. A versioned reference (`url|version`) is not accepted at the moment.
- **Questionnaires:** send `questionnaire` as `url|version`. Without a version the newest installed questionnaire applies. A response that was valid for an older questionnaire version stays valid when it names that version, as long as the server still has it installed. In a check of the examples of IG 0.1.0, all of them validated against questionnaire version 0.1.0, and the ones whose questionnaire changed (see the table above) failed against 0.9.0.
- **Installed versions:** the server lists the installed IG versions in `CapabilityStatement.implementationGuide` (`GET [base]/metadata`, no login needed). The PreNUDGE portal shows them on its start page.
- Switching old versions off and running several IG versions in parallel is under discussion, see [issue 96](https://github.com/HL7Austria/JoanneumResearch-PreNUDGE-AppData-R4/issues/96).

### History

| Date | Questionnaire | Version | Change |
|---|---|---|---|
| 2026-12-15 | WhoQolBrefQuestionnaire | 0.9.1 | Description: deviation from the WHO scoring, all 26 items required, no minimum-items rules ([#89](https://github.com/HL7Austria/JoanneumResearch-PreNUDGE-AppData-R4/issues/89)). |
| 2026-12-15 | all | 0.9.0 | Start of questionnaire versioning ([#72](https://github.com/HL7Austria/JoanneumResearch-PreNUDGE-AppData-R4/issues/72)). WHOQOL-BREF was previously labelled 1.0.0 but published as 0.1.0. |
| 2026-12-15 | [NutritionSugarSaltyQuestionnaire](Questionnaire-NutritionSugarSaltyQuestionnaire.html) | 0.9.1 | Update the display text for the combined food and drink frequency question ([Health Profile #9](https://github.com/jr-health/prenudge-health-profile/issues/9)). |
| 2026-12-15 | [NutritionFruitVegetableQuestionnaire](Questionnaire-NutritionFruitVegetableQuestionnaire.html) | 0.10.0 | Allow 0 portions in DH2 and DH4 ([Health Profile #10](https://github.com/jr-health/prenudge-health-profile/issues/10)). |
