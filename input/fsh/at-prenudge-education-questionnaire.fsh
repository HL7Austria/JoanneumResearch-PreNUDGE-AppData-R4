Alias: $isced = https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/prenudge-isced-2011-education-level

Instance: EducationQuestionnaire
InstanceOf: AtPrenudgeQuestionnaire
Usage: #definition

* version = "0.9.0"
* insert QHpEducationLevelIsced
* url = "https://fhir.hl7.at/prenudge/appdata/r4/Questionnaire/EducationQuestionnaire"
* name = "EducationQuestionnaire"
* title = "Höchster abgeschlossener Bildungsabschluss"
* status = #active
* experimental = false
* subjectType = #Patient
* description = "A simple questionnaire asking for the person's highest completed education level using six ISCED-based answer categories."

* item[+]
  * linkId = "highest-completed-education"
  * code = http://loinc.org#82589-3 "Highest level of education"
  * text = "Was ist Ihre höchste erfolgreich abgeschlossene Ausbildung / Ihr höchster Schul- bzw. Berufsbildungsabschluss?"
  * type = #choice
  * required = true
  * answerOption[+].valueCoding = $isced#isced-1 "ISCED 1: Volksschule, Sonderschule"
  * answerOption[+].valueCoding = $isced#isced-2 "ISCED 2: Hauptschule, Neue Mittelschule, AHS-Unterstufe"
  * answerOption[+].valueCoding = $isced#isced-3 "ISCED 3: AHS-Oberstufe (mit Matura), Polytechnische Schulen, Lehre ohne Matura, berufsbildende Pflichtschulen, berufs- und lehrerbildende mittlere Schulen, sonstige berufsbildende Schulen, Schulen für den medizinisch-technischen Fachdienst"
  * answerOption[+].valueCoding = $isced#isced-4 "ISCED 4: Berufsreifeprüfung (Lehre mit Matura), Gesundheits- und Krankenpflegeschule, mittlere und höhere Speziallehrgänge"
  * answerOption[+].valueCoding = $isced#isced-5 "ISCED 5: BHS-Abschluss (HAK, HLW, HTL), Meister-, Werkmeister- und Bauhandwerkerschule, Aufbaulehrgänge, Kollegs, berufsbildende Akademie, Universitätslehrgang (unter 2 Jahren)"
  * answerOption[+].valueCoding = $isced#isced-6-8 "ISCED 6–8: Bachelor-, Master-, Diplom- und Doktoratstudium"
  * item[+]
    * linkId = "comment"
    * text = "Haben Sie zu Ihrer Antwort noch einen Kommentar oder etwas hinzuzufügen?"
    * type = #string
