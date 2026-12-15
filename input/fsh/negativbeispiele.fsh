Instance: BeispielPatient2
InstanceOf: PatientenProfil
Description: "Beispielpatient"
* identifier[buergerID].value = "12345678910"
* identifier[kvID].value = "A12312345" 
* name[offiziellerName]
  * family = "Mustermann"
  * given = "Maximilian"
* name[geburtsName]
  * family = "Geburtsname"
* name[rufName]
  * given = "Klaus"
* address
  * line = "5 Avenue Anatole France"
  * postalCode = "75007" 
  * city = "Paris"
  * country = "FR"
  * extension[planet].valueString = "Erde"
  * extension[quadrant].valueCode = #alpha
* extension[spezies][+].valueCodeableConcept = $SpeziesCodeSystem#AN "Android"
* extension[spezies][+].valueCodeableConcept = $SpeziesCodeSystem#HS "Human"

Instance: BeispielPatient3
InstanceOf: PatientenProfil
Description: "Beispielpatient"
* identifier[buergerID].value = "12345678910"
* identifier[kvID].value = "123123" 
* name[offiziellerName]
  * family = "Mustermann"
  * given = "Maximilian"
* name[geburtsName]
  * family = "Geburtsname"
* name[rufName]
  * given = "Klaus"
* address
  * line = "Testweg"
  * postalCode = "12345" 
  * city = "Köln"
  * country = "DE"
  * extension[planet].valueString = "Erde"
  * extension[quadrant].valueCode = #alpha
* extension[spezies][+].valueCodeableConcept = $SpeziesCodeSystem#AN "Android"
* extension[spezies][+].valueCodeableConcept = $SpeziesCodeSystem#HS "Human"