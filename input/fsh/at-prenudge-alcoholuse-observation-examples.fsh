Instance: alcoholuse-occasional-example
InstanceOf: AtPrenudgeObservationAlcoholUse
Usage: #example
Title: "Alcohol Use O mapped from Q - Estimated Daily Average Over 12 Months"
Description: "Server-generated estimate for someone reporting daily or almost daily drinking and 4–5 drinks on a typical drinking day."

* identifier[+]
  * system = "https://www.joanneum.at"
  * value = "qr-alc-2026-02-20-001"
* status = #final
* code = http://loinc.org#74013-4 "Alcoholic drinks per day"
* code.text = "Estimated average alcoholic drinks per calendar day over the previous 12 months"
* subject = Reference(Patient/example)
* effectiveDateTime = "2026-02-20T00:00:00Z"
* issued = "2026-02-20T00:00:00Z"
* method = http://snomed.info/sct#87982008 "Manual"
* valueQuantity
  * value = 4.18
  * unit = "drinks/day"
  * system = "http://unitsofmeasure.org"
  * code = #{drinks}/d
* note[+].text = "Estimated average per calendar day over the 12 months before assessment, based on self-reported frequency and quantity categories."
* derivedFrom = Reference(QuestionnaireResponse/AlcoholResponseDaily)

Instance: alcoholuse-never-example
InstanceOf: AtPrenudgeObservationAlcoholUse
Usage: #example
Title: "Alcohol Use O mapped from Q - Non-Drinker"
Description: "Server-generated observation for a lifetime non-drinker (0 drinks per day; the quantity question is not shown)."

* identifier.system = "https://www.joanneum.at"
* identifier.value = "qr-alc-2026-02-27-001"
* status = #final
* code = http://loinc.org#74013-4 "Alcoholic drinks per day"
* code.text = "Estimated average alcoholic drinks per calendar day over the previous 12 months"
* subject = Reference(Patient/example)
* effectiveDateTime = "2026-02-27T00:00:00Z"
* issued = "2026-02-27T00:00:00Z"
* method = http://snomed.info/sct#87982008 "Manual"
* valueQuantity
  * value = 0
  * unit = "drinks/day"
  * system = "http://unitsofmeasure.org"
  * code = #{drinks}/d
* note[+].text = "Estimated average per calendar day over the 12 months before assessment, based on self-reported frequency and quantity categories."
* derivedFrom = Reference(QuestionnaireResponse/AlcoholResponseNever)
