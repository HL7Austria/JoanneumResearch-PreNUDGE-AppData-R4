Profile: AtPrenudgeObservationNutritionVegetablePortions
Parent: AtPrenudgeObservation
Id: at-prenudge-nutrition-vegetableportions-observation
Title: "AT PreNUDGE Observation Nutrition Vegetable Portions"
Description: "Records self-reported portions of vegetables or salad on a typical day, from item DH4 of the PreNUDGE minimal-set questionnaire adapted from ATHIS 2025. The questionnaire records this value for both daily and occasional consumers. Observation code: LOINC 80459-1 'Vegetable servings 24 hour Estimated'."

* insert HpVegetableConsumption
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
Description: "Vegetable portions per day must be between 0 and 99."
Expression: "value.empty() or (value.ofType(Quantity).value >= 0 and value.ofType(Quantity).value <= 99)"
