Profile: AtPrenudgeObservationAlcoholUse
Parent: AtApsObservationAlcoholUse
//TODO: check if for alcohol we also need the overall prenudge observation, this here would be much cleaner and easier to implement
Id: at-prenudge-alcoholuse-observation
Title: "AT PreNUDGE Observation Alcohol Use"
Description: "APS-based profile for alcohol consumption in drinks per calendar day. Apps submit the alcohol QuestionnaireResponse, and the server generates this Observation. Values are estimated for the 12 months before assessment in questionnaire serving sizes. The linked QuestionnaireResponse preserves the reported categories. Missing, unsupported or contradictory answers are represented with dataAbsentReason."

// -------------------------------------------------------------------------------------------------------------------
// from PreNUDGE Observation profile, as multiple inheritance not possible in R4
* insert HpAlcoholConsumptionFrequencyAndAmount
* identifier 1..
* identifier ^short = "Business Identifier for observation, at least one is assigned by the data provider"
* identifier.system 1..
* identifier.system ^short = "The namespace for the identifier value, if no other specifications are given, use your website url"
* identifier.value 1..

* effectiveDateTime 1..
* effectiveDateTime ^short = "The mandatory clinically relevant time for observation"

* issued 1..
* issued ^short = "The mandatory date/time this version was made available"

* method 1..
* method from AtPrenudgeValueSetMethodManualAutomated
* method ^short = "Manual for self-reported values; Automated only if transferred from a device or health platform without manual entry and the device is documented"

* dataAbsentReason MS
* dataAbsentReason ^short = "Reason why no clinically or analytically meaningful result is available"

* note MS
* note ^short = "Comments about the observation including patient comments have to be possible"

* device MS
* device ^short = "(Measurement) Devices should be documented when used"

* component ^short = "Components should only be used when multiple values are inseparably connected to a single measurement (e.g., score domains)."
// -------------------------------------------------------------------------------------------------------------------

* obeys at-prenudge-result-present

* derivedFrom MS
* derivedFrom ^short = "QuestionnaireResponse or other source this alcohol use observation was derived from"

* value[x] 0..1
* value[x] only Quantity
* value[x] ^short = "Drinks per calendar day. When derived from the questionnaire, estimated over the 12 months before assessment."
