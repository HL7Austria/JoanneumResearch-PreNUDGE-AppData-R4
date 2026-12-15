ValueSet: AtPrenudgeValueSetBloodglucoseMealcontextSnomedVS
Id: prenudge-bloodglucose-mealcontext
Title: "AT PreNUDGE Blood Glucose Meal Context"
Description: "Meal context used in the PreNUDGE Blood Glucose questionnaire and observation."
* ^url = "https://fhir.hl7.at/prenudge/appdata/r4/ValueSet/prenudge-bloodglucose-mealcontext"
* ^status = #active
* ^experimental = false
* ^copyright = "Description: Contains information protected by copyright of SNOMED International. Any use of SNOMED CT in Austria requires a valid affiliate license or sublicense. The corresponding license is free of charge, provided that the use only takes place in Austria and fulfills the conditions of the Affiliate License Agreement. Affiliate licenses can be requested directly from the respective NRC via the Member Licensing and Distribution Service (MLDS).https://wiki.hl7.at/index.php?title=SCT:SNOMED_CT

Beschreibung: Enthält durch SNOMED International urheberrechtlich geschützte Information. Jede Verwendung von SNOMED CT in Österreich erfordert eine aufrechte Affiliate Lizenz oder eine Sublizenz. Die entsprechende Lizenz ist kostenlos, vorausgesetzt die Verwendung findet nur in Österreich statt und erfüllt die Bedingungen des Affiliate License Agreements. Affiliate Lizenzen können über das Member Licensing and Distribution Service (MLDS) direkt beim jeweiligen NRC beantragt werden.https://wiki.hl7.at/index.php?title=SCT:SNOMED_CT"

* http://snomed.info/sct#16985007  "Fasting"
* http://snomed.info/sct#16985007  ^designation.use = http://snomed.info/sct#405672008 "Direct questioning"
* http://snomed.info/sct#16985007  ^designation.value = "Nüchtern (nach mindestens 8 Stunden ohne Nahrungsaufnahme)"
* http://snomed.info/sct#307165006 "Before meal" 
* http://snomed.info/sct#307165006 ^designation.use = http://snomed.info/sct#405672008 "Direct questioning"
* http://snomed.info/sct#307165006 ^designation.value = "Vor dem Essen"
* http://snomed.info/sct#24863003  "Postprandial"
* http://snomed.info/sct#24863003  ^designation.use = http://snomed.info/sct#405672008 "Direct questioning"
* http://snomed.info/sct#24863003  ^designation.value = "Nach dem Essen"

// Precomputed expansion (#84) with the German texts, so form renderers without a terminology server (e.g. LHC Questionnaire Viewer) can show the answers.
* ^expansion.timestamp = "2026-12-15T00:00:00+01:00"
* ^expansion.parameter[+].name = "used-codesystem"
* ^expansion.parameter[=].valueUri = "http://snomed.info/sct"
* ^expansion.parameter[+].name = "displayLanguage"
* ^expansion.parameter[=].valueCode = #de-AT
* ^expansion.contains[+].system = "http://snomed.info/sct"
* ^expansion.contains[=].code = #16985007
* ^expansion.contains[=].display = "Nüchtern (nach mindestens 8 Stunden ohne Nahrungsaufnahme)"
* ^expansion.contains[+].system = "http://snomed.info/sct"
* ^expansion.contains[=].code = #307165006
* ^expansion.contains[=].display = "Vor dem Essen"
* ^expansion.contains[+].system = "http://snomed.info/sct"
* ^expansion.contains[=].code = #24863003
* ^expansion.contains[=].display = "Nach dem Essen"
