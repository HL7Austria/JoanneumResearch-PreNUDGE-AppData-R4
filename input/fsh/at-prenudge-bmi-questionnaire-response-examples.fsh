Instance: bmi-questionnaire-response-example
InstanceOf: AtPrenudgeQuestionnaireResponse
Usage: #example
Title: "BMI Questionnaire Response Example"
Description: "Example of self-reported body height and weight used to calculate BMI."

* questionnaire = Canonical(BmiQuestionnaire|0.9.0)
* status = #completed
* subject = Reference(Patient/example)
* authored = "2026-03-20T09:00:00Z"
* identifier.system = "https://www.joanneum.at"
* identifier.value = "qr-bmi-2026-03-20-001"

* item[0]
  * linkId = "bmi"

  * item[0]
    * linkId = "height-cm"
    * answer[0].valueDecimal = 180

  * item[+]
    * linkId = "weight-kg"
    * answer[0].valueDecimal = 81

  * item[+]
    * linkId = "comment"
    * answer[0].valueString = "Selbstberichtete Werte."
