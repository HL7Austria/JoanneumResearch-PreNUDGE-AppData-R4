Instance:   device-wearable-example
InstanceOf: Device
Usage:      #example
Title:      "PreNUDGE Wearable Device Example"
Description: "Example of a wearable fitness tracker referenced from the physical activity wearable observation example."

* meta.profile = "https://fhir.hl7.at/elga/aps/r4/StructureDefinition/at-aps-device"
* identifier[+]
  * system = "https://www.joanneum.at/devices"
  * value  = "dev-wearable-001"
* status         = #active
* manufacturer   = "PreNUDGE Demo Devices GmbH"
* deviceName[+]
  * name = "PreNUDGE Fitness Tracker v1"
  * type = #manufacturer-name
* modelNumber    = "PND-FT-001"
* version[+].value = "1.0"
* patient        = Reference(Patient/example)