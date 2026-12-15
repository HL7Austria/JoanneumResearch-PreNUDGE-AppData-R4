Instance: whoqol-bref-score-example
InstanceOf: AtPrenudgeObservationWHOQOLBrefScore
Usage: #example
Title: "WHOQOL-BREF O Score only mapped from Q"
Description: "Example of a WHOQOL-BREF score observation with the general score, the Q1 and Q2 scores and all four domain scores."

* identifier[+]
  * system = "https://www.joanneum.at"
  * value = "qr-whoqol-2026-02-28-001"
* status = #final
* code.coding[+] = http://loinc.org#98917-8 "WHO Quality of life-BREF [WHOQOL_BREF]"
* code.coding[+] = http://snomed.info/sct#405152002 "Quality of life satisfaction"
* subject = Reference(Patient/example)
* effectiveDateTime = "2026-02-28T10:30:00Z"
* issued = "2026-02-28T10:30:00Z"
* method = http://snomed.info/sct#87982008 "Manual"
* derivedFrom = Reference(QuestionnaireResponse/whoqol-bref-response-example)

* component[generalized]
  * code = http://snomed.info/sct#60132005 "Generalized"
  * valueQuantity
    * value = 75.0
    * unit = "score"
    * system = "http://unitsofmeasure.org"
    * code = #{score}

* component[q1]
  * code = https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/whoqol-bref-score#q1-score "Q1 overall quality of life (0–100)"
  * valueQuantity
    * value = 75.0
    * unit = "score"
    * system = "http://unitsofmeasure.org"
    * code = #{score}

* component[q2]
  * code = https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/whoqol-bref-score#q2-score "Q2 satisfaction with health (0–100)"
  * valueQuantity
    * value = 75.0
    * unit = "score"
    * system = "http://unitsofmeasure.org"
    * code = #{score}

* component[physical]
  * code = http://snomed.info/sct#19388002 "Physical"
  * valueQuantity
    * value = 75.0
    * unit = "score"
    * system = "http://unitsofmeasure.org"
    * code = #{score}

* component[psychological]
  * code = http://snomed.info/sct#60224009 "Psychologic"
  * valueQuantity
    * value = 62.5
    * unit = "score"
    * system = "http://unitsofmeasure.org"
    * code = #{score}

* component[relationships]
  * code = http://snomed.info/sct#272151006 "Relationships"
  * valueQuantity
    * value = 66.7
    * unit = "score"
    * system = "http://unitsofmeasure.org"
    * code = #{score}

* component[environment]
  * code = http://snomed.info/sct#276339004 "Environment"
  * valueQuantity
    * value = 59.4
    * unit = "score"
    * system = "http://unitsofmeasure.org"
    * code = #{score}
