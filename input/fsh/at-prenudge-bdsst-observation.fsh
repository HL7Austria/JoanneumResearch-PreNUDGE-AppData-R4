Alias: $bdsstCodes = https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/at-prenudge-bdsst-codes

Profile: AtPrenudgeObservationBdsstScore
Parent: AtPrenudgeObservation
Id: at-prenudge-bdsst-score-observation
Title: "AT PreNUDGE Observation BDSST Score"
Description: "BDSST score for self-reported daily stressors over the past 12 months. The server maps the sum of all ten items from the submitted QuestionnaireResponse to a score of 0–40. The individual answers are recorded in the source QuestionnaireResponse."

* insert HpSelfReportedStress
* code = $bdsstCodes#bdsst-total-score "BDSST total score"
* value[x] 1..1
* value[x] only Quantity
* valueQuantity.value 1..1
* valueQuantity.unit = "score"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #{score}
* derivedFrom 1..1 MS
* derivedFrom only Reference(QuestionnaireResponse)
* obeys bdsst-score-range

Invariant: bdsst-score-range
Severity: #error
Description: "The BDSST total score is a whole number between 0 and 40."
Expression: "value.ofType(Quantity).value >= 0 and value.ofType(Quantity).value <= 40 and value.ofType(Quantity).value mod 1 = 0"
