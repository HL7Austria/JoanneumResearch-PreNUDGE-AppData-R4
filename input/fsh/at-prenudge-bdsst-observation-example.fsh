Alias: $bdsstCodes = https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/at-prenudge-bdsst-codes

Instance: bdsst-score-example
InstanceOf: AtPrenudgeObservationBdsstScore
Usage: #example
Title: "BDSST Score Observation Example"
Description: "Server-generated BDSST score of 20 derived from bdsst-response-example."

* identifier[+]
  * system = "https://www.joanneum.at"
  * value = "qr-bdsst-2026-06-20-001"
* status = #final
* code = $bdsstCodes#bdsst-total-score "BDSST total score"
* subject = Reference(Patient/example)
* effectiveDateTime = "2026-06-20T09:00:00Z"
* issued = "2026-06-20T09:00:00Z"
* method = http://snomed.info/sct#87982008 "Manual"
* derivedFrom = Reference(QuestionnaireResponse/bdsst-response-example)
* valueQuantity
  * value = 20
  * unit = "score"
  * system = "http://unitsofmeasure.org"
  * code = #{score}
