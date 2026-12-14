Profile: AtPrenudgeObservationWHOQOLBrefScore
Parent: AtPrenudgeObservation
Id:  at-prenudge-whoqol-bref-score-observation
Title: "AT PreNUDGE Observation WHOQOL-BREF Score"
Description: """Observation profile for recording WHOQOL-BREF scores. All scores are recorded as components on a 0–100 scale; Observation.value is not used.

The four domain scores and the single items Q1 and Q2 follow the WHO scoring syntax (WHOQOL-BREF.SPS, variables dom1b–dom4b, f1b and f2b).

**PreNUDGE extension:** the component `generalized` is not part of the WHO 0–100 output. The WHO syntax computes `overall` = mean(Q1, Q2) × 4 on a 4–20 scale only. PreNUDGE transforms it to 0–100 with the same formula used for the domains: (overall − 4) × 100/16, which equals (mean(Q1, Q2) − 1) × 25.

LOINC 98944-2 "Total score [WHOQOL_BREF]" is not used: the WHO scoring defines no total score across all items."""

// LOINC 98917-8 is required; further codings such as SNOMED CT 405152002 "Quality of life satisfaction" are allowed.
* insert HpQualityOfLifeScore
* code = http://loinc.org#98917-8 "WHO Quality of life-BREF [WHOQOL_BREF]"

* value[x] 0..0
* value[x] ^short = "Not used. All scores are represented as components."

* derivedFrom 0..* MS
* derivedFrom only Reference(QuestionnaireResponse)
* derivedFrom ^short = "Reference to the QuestionnaireResponse from which this score was calculated"

* component 7..7
* component ^short = "WHOQOL-BREF scores: general score (PreNUDGE extension), Q1, Q2 and four domain scores"
* component ^slicing.discriminator.type = #pattern
* component ^slicing.discriminator.path = "code"
* component ^slicing.rules = #closed

* component contains
    generalized 1..1 and
    q1 1..1 and
    q2 1..1 and
    physical 1..1 and
    psychological 1..1 and
    relationships 1..1 and
    environment 1..1

* component[generalized] ^short = "PreNUDGE extension: WHO overall (Q1 and Q2) transformed to 0–100"
* component[generalized] ^definition = "Not part of the WHO 0–100 output. WHO overall = mean(Q1, Q2) × 4 (4–20), transformed by PreNUDGE to 0–100: (overall − 4) × 100/16."
* component[generalized].code = http://snomed.info/sct#60132005 "Generalized"
* component[generalized].value[x] only Quantity
* component[generalized].valueQuantity.value 1..1
* component[generalized].valueQuantity.unit = "score"
* component[generalized].valueQuantity.system = "http://unitsofmeasure.org"
* component[generalized].valueQuantity.code = #{score}

* component[q1] ^short = "Q1 overall quality of life, 0–100 (WHO f1b)"
* component[q1].code = https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/whoqol-bref-score#q1-score "Q1 overall quality of life (0–100)"
* component[q1].value[x] only Quantity
* component[q1].valueQuantity.value 1..1
* component[q1].valueQuantity.unit = "score"
* component[q1].valueQuantity.system = "http://unitsofmeasure.org"
* component[q1].valueQuantity.code = #{score}

* component[q2] ^short = "Q2 satisfaction with health, 0–100 (WHO f2b)"
* component[q2].code = https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/whoqol-bref-score#q2-score "Q2 satisfaction with health (0–100)"
* component[q2].value[x] only Quantity
* component[q2].valueQuantity.value 1..1
* component[q2].valueQuantity.unit = "score"
* component[q2].valueQuantity.system = "http://unitsofmeasure.org"
* component[q2].valueQuantity.code = #{score}

* component[physical].code = http://snomed.info/sct#19388002 "Physical"
* component[physical].value[x] only Quantity
* component[physical].valueQuantity.value 1..1
* component[physical].valueQuantity.unit = "score"
* component[physical].valueQuantity.system = "http://unitsofmeasure.org"
* component[physical].valueQuantity.code = #{score}

* component[psychological].code = http://snomed.info/sct#60224009 "Psychologic"
* component[psychological].value[x] only Quantity
* component[psychological].valueQuantity.value 1..1
* component[psychological].valueQuantity.unit = "score"
* component[psychological].valueQuantity.system = "http://unitsofmeasure.org"
* component[psychological].valueQuantity.code = #{score}

* component[relationships].code = http://snomed.info/sct#272151006 "Relationships"
* component[relationships].value[x] only Quantity
* component[relationships].valueQuantity.value 1..1
* component[relationships].valueQuantity.unit = "score"
* component[relationships].valueQuantity.system = "http://unitsofmeasure.org"
* component[relationships].valueQuantity.code = #{score}

* component[environment].code = http://snomed.info/sct#276339004 "Environment"
* component[environment].value[x] only Quantity
* component[environment].valueQuantity.value 1..1
* component[environment].valueQuantity.unit = "score"
* component[environment].valueQuantity.system = "http://unitsofmeasure.org"
* component[environment].valueQuantity.code = #{score}

* obeys whoqol-score-range

Invariant: whoqol-score-range
Severity: #error
Description: "All WHOQOL-BREF component score values must be between 0 and 100."
Expression: "component.value.ofType(Quantity).value.all($this >= 0 and $this <= 100)"
