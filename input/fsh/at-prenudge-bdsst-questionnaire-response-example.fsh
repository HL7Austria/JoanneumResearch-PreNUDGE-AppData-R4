Alias: $bdsstCodes = https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/at-prenudge-bdsst-codes

Instance: bdsst-response-example
InstanceOf: AtPrenudgeQuestionnaireResponse
Usage: #example
Title: "BDSST QuestionnaireResponse Example"
Description: "Completed BDSST response. All ten items sum to 20."

* questionnaire = Canonical(BdsstQuestionnaire|0.9.0)
* status = #completed
* subject = Reference(Patient/example)
* authored = "2026-06-20T09:00:00Z"
* identifier.system = "https://www.joanneum.at"
* identifier.value = "qr-bdsst-2026-06-20-001"

* item[+]
  * linkId = "bdsst"
  * item[+]
    * linkId = "bdsst-q1"
    * answer[0].valueCoding = $bdsstCodes#0 "0 – Gar nicht"
  * item[+]
    * linkId = "bdsst-q2"
    * answer[0].valueCoding = $bdsstCodes#1 "1"
  * item[+]
    * linkId = "bdsst-q3"
    * answer[0].valueCoding = $bdsstCodes#2 "2"
  * item[+]
    * linkId = "bdsst-q4"
    * answer[0].valueCoding = $bdsstCodes#3 "3"
  * item[+]
    * linkId = "bdsst-q5"
    * answer[0].valueCoding = $bdsstCodes#4 "4 – Sehr stark"
  * item[+]
    * linkId = "bdsst-q6"
    * answer[0].valueCoding = $bdsstCodes#0 "0 – Gar nicht"
  * item[+]
    * linkId = "bdsst-q7"
    * answer[0].valueCoding = $bdsstCodes#1 "1"
  * item[+]
    * linkId = "bdsst-q8"
    * answer[0].valueCoding = $bdsstCodes#2 "2"
  * item[+]
    * linkId = "bdsst-q9"
    * answer[0].valueCoding = $bdsstCodes#3 "3"
  * item[+]
    * linkId = "bdsst-q10"
    * answer[0].valueCoding = $bdsstCodes#4 "4 – Sehr stark"
  * item[+]
    * linkId = "bdsst-total-score"
    * answer[0].valueInteger = 20
