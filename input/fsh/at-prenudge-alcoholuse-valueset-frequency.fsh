ValueSet: AtPrenudgeValueSetAlcoholUseFrequencySnomedVS
Id: prenudge-alcoholuse-frequency
Title: "AT PreNUDGE Alcohol Use Frequency"
Description: "Frequencies used in the PreNUDGE alcoholuse questionnaire."
* ^url = "https://fhir.hl7.at/prenudge/appdata/r4/ValueSet/prenudge-alcoholuse-frequency"
* ^status = #active
* ^experimental = false
* ^copyright = "Description: Contains information protected by copyright of SNOMED International. Any use of SNOMED CT in Austria requires a valid affiliate license or sublicense. The corresponding license is free of charge, provided that the use only takes place in Austria and fulfills the conditions of the Affiliate License Agreement. Affiliate licenses can be requested directly from the respective NRC via the Member Licensing and Distribution Service (MLDS).https://wiki.hl7.at/index.php?title=SCT:SNOMED_CT

Beschreibung: Enthält durch SNOMED International urheberrechtlich geschützte Information. Jede Verwendung von SNOMED CT in Österreich erfordert eine aufrechte Affiliate Lizenz oder eine Sublizenz. Die entsprechende Lizenz ist kostenlos, vorausgesetzt die Verwendung findet nur in Österreich statt und erfüllt die Bedingungen des Affiliate License Agreements. Affiliate Lizenzen können über das Member Licensing and Distribution Service (MLDS) direkt beim jeweiligen NRC beantragt werden.https://wiki.hl7.at/index.php?title=SCT:SNOMED_CT"

* http://snomed.info/sct#69620002  "Daily" 
* http://snomed.info/sct#69620002  ^designation.use = http://snomed.info/sct#405672008 "Direct questioning"
* http://snomed.info/sct#69620002  ^designation.value = "Täglich oder fast jeden Tag im letzten Jahr"
* http://snomed.info/sct#307447001 "Six times weekly"
* http://snomed.info/sct#307447001 ^designation.use = http://snomed.info/sct#405672008 "Direct questioning"
* http://snomed.info/sct#307447001 ^designation.value = "An 5 bis 6 Tagen pro Woche"
* http://snomed.info/sct#396113003 "Three to four times a week"
* http://snomed.info/sct#396113003 ^designation.use = http://snomed.info/sct#405672008 "Direct questioning"
* http://snomed.info/sct#396113003 ^designation.value = "An 3 bis 4 Tagen pro Woche"
* http://snomed.info/sct#229800002 "Twice weekly"
* http://snomed.info/sct#229800002 ^designation.use = http://snomed.info/sct#405672008 "Direct questioning"
* http://snomed.info/sct#229800002 ^designation.value = "An 1 bis 2 Tagen pro Woche"
* http://snomed.info/sct#307452006 "Three times monthly"
* http://snomed.info/sct#307452006 ^designation.use = http://snomed.info/sct#405672008 "Direct questioning"
* http://snomed.info/sct#307452006 ^designation.value = "An 2 bis 3 Tagen pro Monat"
* http://snomed.info/sct#307450003 "Once monthly"
* http://snomed.info/sct#307450003 ^designation.use = http://snomed.info/sct#405672008 "Direct questioning"
* http://snomed.info/sct#307450003 ^designation.value = "Einmal pro Monat"
* http://snomed.info/sct#445547001 "Every two months"
* http://snomed.info/sct#445547001 ^designation.use = http://snomed.info/sct#405672008 "Direct questioning"
* http://snomed.info/sct#445547001 ^designation.value = "Weniger als einmal pro Monat"
* http://snomed.info/sct#105542008 "Current non-drinker of alcohol"
* http://snomed.info/sct#105542008 ^designation.use = http://snomed.info/sct#405672008 "Direct questioning"
* http://snomed.info/sct#105542008 ^designation.value = "Nicht in den letzten 12 Monaten, da ich keinen Alkohol mehr trinke"
* http://snomed.info/sct#783261004 "Lifetime non-drinker of alcohol"
* http://snomed.info/sct#783261004 ^designation.use = http://snomed.info/sct#405672008 "Direct questioning"
* http://snomed.info/sct#783261004 ^designation.value = "Nie oder lediglich einige wenige Schlucke in meinem Leben"

// Precomputed expansion (#84) with the German texts, so form renderers without a terminology server (e.g. LHC Questionnaire Viewer) can show the answers.
* ^expansion.timestamp = "2026-12-15T00:00:00+01:00"
* ^expansion.parameter[+].name = "used-codesystem"
* ^expansion.parameter[=].valueUri = "http://snomed.info/sct"
* ^expansion.parameter[+].name = "displayLanguage"
* ^expansion.parameter[=].valueCode = #de-AT
* ^expansion.contains[+].system = "http://snomed.info/sct"
* ^expansion.contains[=].code = #69620002
* ^expansion.contains[=].display = "Täglich oder fast jeden Tag im letzten Jahr"
* ^expansion.contains[+].system = "http://snomed.info/sct"
* ^expansion.contains[=].code = #307447001
* ^expansion.contains[=].display = "An 5 bis 6 Tagen pro Woche"
* ^expansion.contains[+].system = "http://snomed.info/sct"
* ^expansion.contains[=].code = #396113003
* ^expansion.contains[=].display = "An 3 bis 4 Tagen pro Woche"
* ^expansion.contains[+].system = "http://snomed.info/sct"
* ^expansion.contains[=].code = #229800002
* ^expansion.contains[=].display = "An 1 bis 2 Tagen pro Woche"
* ^expansion.contains[+].system = "http://snomed.info/sct"
* ^expansion.contains[=].code = #307452006
* ^expansion.contains[=].display = "An 2 bis 3 Tagen pro Monat"
* ^expansion.contains[+].system = "http://snomed.info/sct"
* ^expansion.contains[=].code = #307450003
* ^expansion.contains[=].display = "Einmal pro Monat"
* ^expansion.contains[+].system = "http://snomed.info/sct"
* ^expansion.contains[=].code = #445547001
* ^expansion.contains[=].display = "Weniger als einmal pro Monat"
* ^expansion.contains[+].system = "http://snomed.info/sct"
* ^expansion.contains[=].code = #105542008
* ^expansion.contains[=].display = "Nicht in den letzten 12 Monaten, da ich keinen Alkohol mehr trinke"
* ^expansion.contains[+].system = "http://snomed.info/sct"
* ^expansion.contains[=].code = #783261004
* ^expansion.contains[=].display = "Nie oder lediglich einige wenige Schlucke in meinem Leben"
