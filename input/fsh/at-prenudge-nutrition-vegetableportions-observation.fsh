Profile: AtPrenudgeObservationNutritionVegetablePortions
Parent: AtPrenudgeObservation
Id: at-prenudge-nutrition-vegetableportions-observation
Title: "AT PreNUDGE Observation Nutrition Vegetable Portions"
Description: "Records self-reported daily portions of vegetables or salad from item DH4 of the PreNUDGE minimal-set questionnaire informed by the Austrian dietary guidelines. Applicable only for respondents who eat vegetables daily (DH3 = 'Täglich oder mehrmals täglich'). Observation code: LOINC 80459-1 'Vegetable servings 24 hour Estimated'."

* code = http://loinc.org#80459-1 "Vegetable servings 24 hour Estimated"
* value[x] 0..1
* value[x] only Quantity
* valueQuantity.value 1..1
* valueQuantity.unit = "Portionen"
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.code = #{serving}
* derivedFrom 0..* MS
* derivedFrom only Reference(QuestionnaireResponse)
* derivedFrom ^short = "Reference to the QuestionnaireResponse from which this observation was derived"
* obeys nutrition-vegetable-portions-range

Invariant: nutrition-vegetable-portions-range
Severity: #error
Description: "Vegetable portions per day must be between 1 and 99."
Expression: "value.empty() or (value.ofType(Quantity).value >= 1 and value.ofType(Quantity).value <= 99)"
