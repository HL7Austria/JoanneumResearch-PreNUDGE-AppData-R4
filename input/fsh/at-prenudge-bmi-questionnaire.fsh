Instance: BmiQuestionnaire
InstanceOf: AtPrenudgeQuestionnaire
Usage: #definition

* version = "0.9.0"
* insert QHpBodyMassIndex
* url = "https://fhir.hl7.at/prenudge/appdata/r4/Questionnaire/BmiQuestionnaire"
* name = "BmiQuestionnaire"
* title = "Körpergröße, Körpergewicht und Body Mass Index (BMI)"
* status = #active
* experimental = false
* subjectType = #Patient
* description = "Questionnaire for self-reporting body height in cm and current body weight in kg. The server-side StructureMap extracts separate height and weight Observations and calculates the BMI Observation from these answers."

* item[+]
  * linkId = "bmi"
  * text = "Body Mass Index (BMI)"
  * type = #group

  * item[+]
    * linkId = "height-cm"
    * code = http://loinc.org#8302-2 "Body height"
    * text = "Wie groß sind Sie in cm?"
    * type = #decimal
    * required = true
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * valueDecimal = 50
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/maxValue"
      * valueDecimal = 250
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/maxDecimalPlaces"
      * valueInteger = 1

  * item[+]
    * linkId = "weight-kg"
    * code = http://loinc.org#29463-7 "Body weight"
    * text = "Welches Gewicht in kg haben Sie zurzeit?"
    * type = #decimal
    * required = true
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/minValue"
      * valueDecimal = 20
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/maxValue"
      * valueDecimal = 300
    * extension[+]
      * url = "http://hl7.org/fhir/StructureDefinition/maxDecimalPlaces"
      * valueInteger = 1

  * item[+]
    * linkId = "comment"
    * text = "Haben Sie zu Ihren Angaben noch einen Kommentar oder etwas hinzuzufügen?"
    * type = #string
