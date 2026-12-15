Alias: $bdsstCodes = https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/at-prenudge-bdsst-codes
Alias: $bdsstCalculatedExpression = http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-calculatedExpression

RuleSet: BdsstAnswerOptions
* type = #choice
* answerOption[+].valueCoding = $bdsstCodes#0 "0 – Gar nicht"
* answerOption[+].valueCoding = $bdsstCodes#1 "1"
* answerOption[+].valueCoding = $bdsstCodes#2 "2"
* answerOption[+].valueCoding = $bdsstCodes#3 "3"
* answerOption[+].valueCoding = $bdsstCodes#4 "4 – Sehr stark"

Instance: BdsstQuestionnaire
InstanceOf: AtPrenudgeQuestionnaire
Usage: #definition

* version = "0.9.0"
* insert QHpSelfReportedStress
* url = "https://fhir.hl7.at/prenudge/appdata/r4/Questionnaire/BdsstQuestionnaire"
* name = "BdsstQuestionnaire"
* title = "Brief Daily Stressors Screening Tool (BDSST)"
* status = #active
* experimental = false
* language = #de
* subjectType = #Patient
* description = "German BDSST for self-reported daily stressors over the past 12 months. PreNUDGE sums all ten items (0–40)."
* copyright = "Scholten, S., Lavallee, K., Velten, J., Zhang, X.-C., & Margraf, J. (2020). The brief daily stressors screening tool: An introduction and evaluation. Stress and Health, 36(5), 686–692. https://doi.org/10.1002/smi.2965. German instrument: https://fbz-bochum.de/bdsst-brief-daily-stressors-screening-tool. The authors' permission for use in commercial apps is conditional on attribution and free use. See https://github.com/jr-health/prenudge-health-profile/issues/14#issuecomment-7280840404."
* code = $bdsstCodes#bdsst

* item[+]
  * linkId = "bdsst"
  * text = "Alltägliche Belastungen"
  * type = #group

  * item[+]
    * linkId = "bdsst-intro"
    * type = #display
    * text = "Es gibt im Alltag gelegentlich kleinere und größere Herausforderungen, die ständig wiederkehren können, an die man sich manchmal nicht gewöhnen kann und die mehr oder weniger belastend sein können. Bitte kreuzen Sie an, ob und wie stark Sie durch die folgenden Ärgernisse oder Unannehmlichkeiten in den vergangenen 12 Monaten belastet waren."

  * item[+]
    * linkId = "bdsst-burden"
    * type = #display
    * text = "Meine Belastung durch:"

  * item[+]
    * linkId = "bdsst-q1"
    * text = "Schwierigkeiten mit sozialen Verpflichtungen (z.B. Vereine, Organisationen)"
    * insert BdsstAnswerOptions
    * required = true

  * item[+]
    * linkId = "bdsst-q2"
    * text = "Schwierigkeiten mit familiären Verpflichtungen (z.B. Haushalt, Pflegeleistungen, Kindererziehung, Schule)"
    * insert BdsstAnswerOptions
    * required = true

  * item[+]
    * linkId = "bdsst-q3"
    * text = "Gesundheitliche Probleme (z.B. Krankheiten, chronische Leiden)"
    * insert BdsstAnswerOptions
    * required = true

  * item[+]
    * linkId = "bdsst-q4"
    * text = "Finanzielle Einschränkungen (z.B. niedriges Einkommen, Ratenzahlungen)"
    * insert BdsstAnswerOptions
    * required = true

  * item[+]
    * linkId = "bdsst-q5"
    * text = "Unzufriedenheit mit dem Studium/der Arbeit (z.B. Prüfungen, Unterforderung, Überforderung)"
    * insert BdsstAnswerOptions
    * required = true

  * item[+]
    * linkId = "bdsst-q6"
    * text = "Schwierigkeiten mit (Neben-)Tätigkeiten (z.B. Vereinbarkeit mit dem Studium, hohe Verantwortung, Lärmbelästigung)"
    * insert BdsstAnswerOptions
    * required = true

  * item[+]
    * linkId = "bdsst-q7"
    * text = "Unzufriedenheit mit Wohnsituation (z.B. Lärm, zu kleine Wohnung)"
    * insert BdsstAnswerOptions
    * required = true

  * item[+]
    * linkId = "bdsst-conflicts"
    * type = #display
    * text = "Häufige Unstimmigkeiten, Auseinandersetzungen, Spannungen mit:"

  * item[+]
    * linkId = "bdsst-q8"
    * text = "Nahestehenden Personen (z.B. Familie, im Haushalt, Freunde, Partner/Partnerin)"
    * insert BdsstAnswerOptions
    * required = true

  * item[+]
    * linkId = "bdsst-q9"
    * text = "Anderen Personen (z.B. Kollegen, Kommilitonen/innen, Nachbarn, Mietern, Vermietern)"
    * insert BdsstAnswerOptions
    * required = true

  * item[+]
    * linkId = "bdsst-q10"
    * text = "Sonstige Belastungen, die bisher noch nicht erwähnt wurden"
    * insert BdsstAnswerOptions
    * required = true

  * item[+]
    * linkId = "bdsst-total-score"
    * text = "BDSST-Gesamtscore (0–40)"
    * type = #integer
    * readOnly = true
    * extension[+]
      * url = $bdsstCalculatedExpression
      * valueExpression
        * language = #text/fhirpath
        * description = "Sum of all ten items. A missing answer leaves the score empty."
        * expression = "%resource.item.where(linkId='bdsst').item.where(linkId='bdsst-q1').answer.value.ofType(Coding).where(system='https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/at-prenudge-bdsst-codes').code.toInteger() + %resource.item.where(linkId='bdsst').item.where(linkId='bdsst-q2').answer.value.ofType(Coding).where(system='https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/at-prenudge-bdsst-codes').code.toInteger() + %resource.item.where(linkId='bdsst').item.where(linkId='bdsst-q3').answer.value.ofType(Coding).where(system='https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/at-prenudge-bdsst-codes').code.toInteger() + %resource.item.where(linkId='bdsst').item.where(linkId='bdsst-q4').answer.value.ofType(Coding).where(system='https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/at-prenudge-bdsst-codes').code.toInteger() + %resource.item.where(linkId='bdsst').item.where(linkId='bdsst-q5').answer.value.ofType(Coding).where(system='https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/at-prenudge-bdsst-codes').code.toInteger() + %resource.item.where(linkId='bdsst').item.where(linkId='bdsst-q6').answer.value.ofType(Coding).where(system='https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/at-prenudge-bdsst-codes').code.toInteger() + %resource.item.where(linkId='bdsst').item.where(linkId='bdsst-q7').answer.value.ofType(Coding).where(system='https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/at-prenudge-bdsst-codes').code.toInteger() + %resource.item.where(linkId='bdsst').item.where(linkId='bdsst-q8').answer.value.ofType(Coding).where(system='https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/at-prenudge-bdsst-codes').code.toInteger() + %resource.item.where(linkId='bdsst').item.where(linkId='bdsst-q9').answer.value.ofType(Coding).where(system='https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/at-prenudge-bdsst-codes').code.toInteger() + %resource.item.where(linkId='bdsst').item.where(linkId='bdsst-q10').answer.value.ofType(Coding).where(system='https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/at-prenudge-bdsst-codes').code.toInteger()"

  * item[+]
    * linkId = "bdsst-comment"
    * text = "Haben Sie zu Ihren Antworten noch einen Kommentar oder etwas hinzuzufügen?"
    * type = #string
