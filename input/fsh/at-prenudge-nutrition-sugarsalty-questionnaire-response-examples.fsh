Alias: $athis = https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/athis-answers

Instance: nutrition-sugarsalty-response-daily-example
InstanceOf: AtPrenudgeQuestionnaireResponse
Usage: #example
Title: "Nutrition Sugar Salty Q - Daily Consumption Example"
Description: "Example response for daily or multiple-times-daily consumption of sugary, fatty, and salty foods (DH6 = code#1)."

* questionnaire = Canonical(NutritionSugarSaltyQuestionnaire|0.9.0)
* status = #completed
* subject = Reference(Patient/example)
* authored = "2026-06-01T09:15:00Z"
* identifier.system = "https://www.joanneum.at"
* identifier.value = "qr-nut-ss-2026-06-01-001"

* item[+]
  * linkId = "DH6"
  * text = "DH6: Wie oft konsumieren Sie fett-, zucker- und salzreiche Lebensmittel, wie Süßigkeiten, Mehlspeisen, Knabbereien und trinken Sie energiereiche Getränke wie Limonaden in einer typischen Woche?\n\nDazu zählen: zuckerhaltige Erfrischungsgetränke (\"Softdrinks\") wie Cola, Fanta, Sprite, Eistee, Energy-Drinks; zuckerhaltige Limonaden; zuckerhaltige Sirup-Getränke.\n\nNicht dazu zählen: Erfrischungsgetränke mit ausschließlich künstlichen Süßstoffen; Diät-, Light- und Zero-Getränke; gezuckerter Tee oder Kaffee."
  * answer[+]
    * valueCoding = $athis#diet-daily-or-more "Täglich oder mehrmals täglich"
    * item[+]
      * linkId = "DH6-comment"
      * answer[+].valueString = "Trinke täglich Cola und esse Kekse."

Instance: nutrition-sugarsalty-response-rare-example
InstanceOf: AtPrenudgeQuestionnaireResponse
Usage: #example
Title: "Nutrition Sugar Salty Q - Rare Consumption Example"
Description: "Example response for less-than-once-weekly consumption of sugary, fatty, and salty foods (DH6 = code#4)."

* questionnaire = Canonical(NutritionSugarSaltyQuestionnaire|0.9.0)
* status = #completed
* subject = Reference(Patient/example)
* authored = "2026-06-02T09:15:00Z"
* identifier.system = "https://www.joanneum.at"
* identifier.value = "qr-nut-ss-2026-06-02-001"

* item[+]
  * linkId = "DH6"
  * text = "DH6: Wie oft konsumieren Sie fett-, zucker- und salzreiche Lebensmittel, wie Süßigkeiten, Mehlspeisen, Knabbereien und trinken Sie energiereiche Getränke wie Limonaden in einer typischen Woche?\n\nDazu zählen: zuckerhaltige Erfrischungsgetränke (\"Softdrinks\") wie Cola, Fanta, Sprite, Eistee, Energy-Drinks; zuckerhaltige Limonaden; zuckerhaltige Sirup-Getränke.\n\nNicht dazu zählen: Erfrischungsgetränke mit ausschließlich künstlichen Süßstoffen; Diät-, Light- und Zero-Getränke; gezuckerter Tee oder Kaffee."
  * answer[+]
    * valueCoding = $athis#diet-less-than-once-per-week "Weniger als einmal pro Woche"
    * item[+]
      * linkId = "DH6-comment"
      * answer[+].valueString = "Versuche, Süßigkeiten zu vermeiden."

Instance: nutrition-sugarsalty-response-not-stated-example
InstanceOf: AtPrenudgeQuestionnaireResponse
Usage: #example
Title: "Nutrition Sugar Salty Q - Not Stated Example"
Description: "Example response using the universal ATHIS answer 'Keine Angabe'."

* questionnaire = Canonical(NutritionSugarSaltyQuestionnaire|0.9.0)
* status = #completed
* subject = Reference(Patient/example)
* authored = "2026-06-03T09:15:00Z"
* identifier.system = "https://www.joanneum.at"
* identifier.value = "qr-nut-ss-2026-06-03-not-stated"
* item[+]
  * linkId = "DH6"
  * answer[+].valueCoding = $athis#meta-not-stated "Keine Angabe"
