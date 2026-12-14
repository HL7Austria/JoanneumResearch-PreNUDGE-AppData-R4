Alias: $athis = https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/athis-answers

Instance: NutritionSugarSaltyQuestionnaire
InstanceOf: AtPrenudgeQuestionnaire
Usage: #definition

* version = "0.9.0"
* insert QHpSugarySaltyFoodsPortionsWeek
* url = "https://fhir.hl7.at/prenudge/appdata/r4/Questionnaire/NutritionSugarSaltyQuestionnaire"
* name = "NutritionSugarSaltyQuestionnaire"
* title = "Konsumhäufigkeit fett-, zucker- und salzreicher Lebensmittel und energiereicher Getränke"
* status = #active
* experimental = false
* subjectType = #Patient
* description = "PreNUDGE minimal-set questionnaire on the consumption frequency of fatty, sugary, and salty foods and energy-dense drinks in a typical week. The question groups foods and drinks in line with the Austrian dietary guidelines. The question reuses the frequency categories and soft-drink guidance from ATHIS 2025 item DH6."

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
