Alias: $athis = https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/athis-answers

Instance: NutritionSugarSaltyQuestionnaire
InstanceOf: AtPrenudgeQuestionnaire
Usage: #definition

* url = "https://fhir.hl7.at/prenudge/appdata/r4/Questionnaire/NutritionSugarSaltyQuestionnaire"
* name = "NutritionSugarSaltyQuestionnaire"
* title = "Konsumhäufigkeit fett-, zucker- und salzreicher Lebensmittel und energiereicher Getränke"
* status = #active
* experimental = false
* subjectType = #Patient
* description = "PreNUDGE minimal-set questionnaire informed by the Austrian dietary guidelines for fatty, sugary, and salty foods and energy-dense drinks. The question records self-reported consumption frequency in a typical week. It reuses the existing DH6 item identifier and frequency codes."

* item[+]
  * linkId = "DH6"
  * text = "DH6: Wie oft konsumieren Sie fett-, zucker- und salzreiche Lebensmittel, wie Süßigkeiten, Mehlspeisen, Knabbereien und trinken Sie energiereiche Getränke wie Limonaden in einer typischen Woche?\n\nDazu zählen: zuckerhaltige Erfrischungsgetränke (\"Softdrinks\") wie Cola, Fanta, Sprite, Eistee, Energy-Drinks; zuckerhaltige Limonaden; zuckerhaltige Sirup-Getränke.\n\nNicht dazu zählen: Erfrischungsgetränke mit ausschließlich künstlichen Süßstoffen; Diät-, Light- und Zero-Getränke; gezuckerter Tee oder Kaffee."
  * type = #choice
  * required = true
  * repeats = false
  * answerOption[+].valueCoding = $athis#diet-daily-or-more "Täglich oder mehrmals täglich"
  * answerOption[+].valueCoding = $athis#diet-4-6-per-week "4 bis 6 Mal pro Woche"
  * answerOption[+].valueCoding = $athis#diet-1-3-per-week "1 bis 3 Mal pro Woche"
  * answerOption[+].valueCoding = $athis#diet-less-than-once-per-week "Weniger als einmal pro Woche"
  * answerOption[+].valueCoding = $athis#diet-never "Nie"
  * answerOption[+].valueCoding = $athis#meta-unknown "Weiß nicht"
  * answerOption[+].valueCoding = $athis#meta-not-stated "Keine Angabe"
  * item[+]
    * linkId = "DH6-comment"
    * text = "Haben Sie zu Ihrer Antwort noch einen Kommentar oder etwas hinzuzufügen?"
    * type = #string
