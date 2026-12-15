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

### History

| Date | Questionnaire | Version | Change |
|---|---|---|---|
| 2026-12-15 | all | 0.9.0 | Start of questionnaire versioning ([#72](https://github.com/HL7Austria/JoanneumResearch-PreNUDGE-AppData-R4/issues/72)). WHOQOL-BREF was previously labelled 1.0.0 but published as 0.1.0. |
| 2026-12-15 | [NutritionSugarSaltyQuestionnaire](Questionnaire-NutritionSugarSaltyQuestionnaire.html) | 0.9.1 | Update the display text for the combined food and drink frequency question ([Health Profile #9](https://github.com/jr-health/prenudge-health-profile/issues/9)). |
| 2026-12-15 | [NutritionFruitVegetableQuestionnaire](Questionnaire-NutritionFruitVegetableQuestionnaire.html) | 0.10.0 | Allow 0 portions in DH2 and DH4 ([Health Profile #10](https://github.com/jr-health/prenudge-health-profile/issues/10)). |
