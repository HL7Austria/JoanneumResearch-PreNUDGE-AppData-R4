CodeSystem: AtPrenudgeCodeSystemIsced2011EducationLevel
Id: prenudge-isced-2011-education-level
Title: "AT PreNUDGE ISCED-based Education Category Codes"
Description: "Local representation of the six ISCED-based answer groups for the highest completed education level used in PreNUDGE."
* ^url = "https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/prenudge-isced-2011-education-level"
* ^status = #active
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete

* #isced-1 "ISCED 1: Volksschule, Sonderschule"
* #isced-2 "ISCED 2: Hauptschule, Neue Mittelschule, AHS-Unterstufe"
* #isced-3 "ISCED 3: AHS-Oberstufe (mit Matura), Polytechnische Schulen, Lehre ohne Matura, berufsbildende Pflichtschulen, berufs- und lehrerbildende mittlere Schulen, sonstige berufsbildende Schulen, Schulen für den medizinisch-technischen Fachdienst"
* #isced-4 "ISCED 4: Berufsreifeprüfung (Lehre mit Matura), Gesundheits- und Krankenpflegeschule, mittlere und höhere Speziallehrgänge"
* #isced-5 "ISCED 5: BHS-Abschluss (HAK, HLW, HTL), Meister-, Werkmeister und Bauhandwerkerschule, Aufbaulehrgänge, Kollegs, berufsbildende Akademie, Universitäter Lehrgang (unter 2 Jahren)"
* #isced-6-8 "ISCED 6–8: Bachelor-, Master-, Diplom- und Doktoratstudium"

ValueSet: AtPrenudgeValueSetIsced2011EducationLevel
Id: prenudge-isced-2011-education-level
Title: "AT PreNUDGE ISCED-based Education Category ValueSet"
Description: "The six current answer groups for highest completed education in PreNUDGE."
* ^url = "https://fhir.hl7.at/prenudge/appdata/r4/ValueSet/prenudge-isced-2011-education-level"
* ^status = #active
* ^experimental = false

* include codes from system https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/prenudge-isced-2011-education-level
