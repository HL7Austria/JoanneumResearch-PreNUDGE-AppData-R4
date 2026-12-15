Alias: $alcoholDrinkingDay = https://fhir.hl7.at/prenudge/appdata/r4/CodeSystem/prenudge-alcoholuse-drinks-per-drinking-day

Instance: AlcoholUseQuestionnaire
InstanceOf: AtPrenudgeQuestionnaire
Usage: #definition

* version = "0.9.0"
* insert QHpAlcoholConsumptionFrequencyAndAmount
* url = "https://fhir.hl7.at/prenudge/appdata/r4/Questionnaire/AlcoholUseQuestionnaire"
* name = "AlcoholUseQuestionnaire"
* title = "Alkoholkonsum im letzten Jahr"
* status = #active
* subjectType = #Patient
* description = "PreNUDGE Health Profile questionnaire for drinking frequency in the last 12 months (ATHIS AL1) and the consumption category on a typical drinking day."

* item[+]
  * linkId = "alcohol-frequency"
  * text = "Wie oft haben Sie in den letzten zwölf Monaten Alkohol getrunken?"
  * type = #choice
  * required = true
  * answerValueSet = Canonical(AtPrenudgeValueSetAlcoholUseFrequencySnomedVS)
  * item[+]
    * linkId = "comment"
    * text = "Haben Sie zu Ihrer Antwort noch einen Kommentar oder etwas hinzuzufügen?"
    * type = #string

* item[+]
  * linkId = "alcohol-drinks-per-drinking-day"
  * text = "Wie viele Getränke trinken Sie im Durchschnitt an einem solchen Tag, wenn Sie Alkohol trinken? 1 Glas = 0,3 l Bier, 1/8 l Wein, 4 cl Spirituosen"
  * type = #choice
  * required = true
  // Only for drinkers: not shown for "current non-drinker" or "lifetime non-drinker".
  * enableWhen[+]
    * question = "alcohol-frequency"
    * operator = #!=
    * answerCoding = http://snomed.info/sct#105542008
  * enableWhen[+]
    * question = "alcohol-frequency"
    * operator = #!=
    * answerCoding = http://snomed.info/sct#783261004
  * enableBehavior = #all
  * answerOption[+].valueCoding = $alcoholDrinkingDay#16-or-more "16 oder mehr Getränke/Gläser pro Tag"
  * answerOption[+].valueCoding = $alcoholDrinkingDay#10-15 "10–15 Getränke/Gläser pro Tag"
  * answerOption[+].valueCoding = $alcoholDrinkingDay#6-9 "6–9 Getränke/Gläser pro Tag"
  * answerOption[+].valueCoding = $alcoholDrinkingDay#4-5 "4–5 Getränke/Gläser pro Tag"
  * answerOption[+].valueCoding = $alcoholDrinkingDay#3 "3 Getränke/Gläser pro Tag"
  * answerOption[+].valueCoding = $alcoholDrinkingDay#2 "2 Getränke/Gläser pro Tag"
  * answerOption[+].valueCoding = $alcoholDrinkingDay#1 "1 Getränk/Glas pro Tag"
  * answerOption[+].valueCoding = $alcoholDrinkingDay#0 "0 Getränk/Glas pro Tag"
  * item[+]
    * linkId = "alcohol-quantity-comment"
    * text = "Haben Sie zu Ihrer Antwort noch einen Kommentar oder etwas hinzuzufügen?"
    * type = #string
