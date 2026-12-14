Instance: AlcoholResponseDaily
InstanceOf: AtPrenudgeQuestionnaireResponse
Title: "Alcohol Use Q - Daily"
Usage: #example
Description: "Example response reporting daily or almost daily drinking and 4–5 drinks on a typical drinking day."

* questionnaire = Canonical(AlcoholUseQuestionnaire|0.9.0)
* status = #completed
* subject = Reference(Patient/example)
* authored = 2026-02-20T00:00:00Z
* identifier.system = "https://www.joanneum.at"
* identifier.value = "qr-alc-2026-02-20-001"

* item[0]
  * linkId = "alcohol-frequency"
  * answer[0].valueCoding.system = "http://snomed.info/sct"
  * answer[=].valueCoding.code = #69620002
  * answer[=].valueCoding.display = "Daily"

* item[+]
  * linkId = "alcohol-drinks-per-drinking-day"
  * answer[+].valueCoding = $alcoholDrinkingDay#4-5 "4–5 Getränke/Gläser pro Tag"

Instance: AlcoholResponseNever
InstanceOf: AtPrenudgeQuestionnaireResponse
Title: "Alcohol Use Q - Non-Drinker"
Usage: #example
Description: "Example response reporting lifetime non-drinking; the quantity question is not shown."

* questionnaire = Canonical(AlcoholUseQuestionnaire|0.9.0)
* status = #completed
* subject = Reference(Patient/example)
* authored = 2026-02-27T00:00:00Z
* identifier.system = "https://www.joanneum.at"
* identifier.value = "qr-alc-2026-02-27-001"

* item[0]
  * linkId = "alcohol-frequency"
  * answer[0]
    * valueCoding.system = "http://snomed.info/sct"
    * valueCoding.code = #783261004
    * valueCoding.display = "Lifetime non-drinker of alcohol"
    * item[+]
      * linkId = "comment"
      * answer[0].valueString = "Ich trinke zwar nicht, bin aber als Kind in ein Fass hausgemachten Schnaps gefallen. Zählt das?"
