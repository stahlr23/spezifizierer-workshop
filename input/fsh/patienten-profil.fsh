Alias: $Planet = http://fhir.ufp/StructureDefinition/planet
Alias: $SpeziesValueSet = http://fhir.ufp/ValueSet/species
Alias: $SpeziesCodeSystem = http://fhir.ufp/CodeSystem/species
Profile: PatientenProfil
Parent: Patient
Title: "Mein Patientenprofil"
Description: "Dies ist lediglich ein Schulungsprofil"
* active 1..1
* active = true (exactly)
* obeys kvid-vs-meldeadresse //übung 7
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "$this"
* identifier ^slicing.rules = #open
* identifier contains buergerID 1..1 MS and kvID 0..1 MS
* identifier[buergerID] ^patternIdentifier.system = "http://fhir.ufp/NamingSystem/ufp-citizen-id"
  * value 1.. MS
  * system 1.. MS
//  * system = "http://fhir.ufp/NamingSystem/ufp-citizen-id" (exactly)
* identifier[kvID] ^patternIdentifier.system = "http://fhir.de/sid/gkv/kvid-10"
  * value 1.. MS
  * value obeys kvid-pattern
  * system 1.. MS
//  * system = "http://fhir.de/sid/gkv/kvid-10" (exactly)
* name ^slicing.discriminator.type = #value
* name ^slicing.discriminator.path = "use" 
* name ^slicing.rules = #open
* name contains offiziellerName 1..1 MS and rufName 0..* MS and geburtsName 0..1
* name[offiziellerName]
  * use 1..1 MS 
  * use = #official
  * family 1.. MS
  * given 1.. MS
* name[rufName]
  * use 1..1 MS 
  * use = #nickname
  * given 1.. MS
* name[geburtsName]
  * use 1..1 MS 
  * use = #maiden
  * family 1.. MS
* birthDate MS
* address 1.. MS
* address only MeineAdresse
* contact.address only MeineAdresse
* extension contains Spezies named spezies 1..* MS

Profile: MeineAdresse
Parent: Address
Title: "Mein Adress-Profil"
Description: "Profil mit einheitlichen Constraints für 'Address'" 
* line 1.. MS
* postalCode 1.. MS
* city 1.. MS
* extension contains $Planet named planet 1..1 MS and Quadrant named quadrant 1..1 MS 
  * ^comment = "Angabe des Planeten ist für extraterrestrische Briefzustellung zwingend notwendig"


Instance: BeispielPatient1
InstanceOf: PatientenProfil
Description: "Beispielpatient"
* identifier[buergerID].value = "12345678910"
* identifier[kvID].value = "A123123123" 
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
/*  * code = #AN
  * system = "http://fhir.ufp/ValueSet/species"
  * dispaly = "Androide" */

Instance: BeispielPatient2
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

CodeSystem: QuadrantenDerMilchstrasse
Title: "Quadranten der Milchstraße"
Description: "Terminolgie Quadranten der Milchstraße"
* insert Metadaten
* #alpha "Alpha-Quadrant" "Alpha-Quadrant der Milchstraße"
* #beta "Beta-Quadrant" "Beta-Quadrant der Milchstraße"
* #gamma "Gamma-Quadrant" "Gamma-Quadrant der Milchstraße"
* #delta "Delta-Quadrant" "Delta-Quadrant der Milchstraße"

ValueSet: QuadrantenValueSet
* insert Metadaten
* include codes from system QuadrantenDerMilchstrasse

Extension: Quadrant
Context: Address
* value[x] only code
* value[x] from QuadrantenValueSet (required)

Extension: Spezies
Context: Patient, Patient.contact, RelatedPerson, Practitioner
Description: "Extension zur Angabe der Spezies einer Person"
* value[x] only CodeableConcept
* value[x] from $SpeziesValueSet (required)
* value[x].coding
  * code 1..1 MS
  * system 1..1 MS
  * display 1..1 MS

RuleSet: Metadaten
* ^purpose = "Dies ist ein Test"
* ^copyright = "stahlr - 2026" 

// Übung 7 
Invariant: kvid-vs-meldeadresse
Description: "kvID setzt Meldeadresse voraus"
Expression: "Patient.identifier.where(system = 'http://fhir.de/sid/gkv/kvid-10').empty() or patient.address.where(country = 'DE').exists()"
Severity: #warning

Invariant: kvid-pattern
Description: "kvid muss 10-Stellig sein - beginnend mit einem Großbuchstaben, gefolgt von neun Ziffern"
Expression: "matches('^[A-Za-z][0-9]{9}$')"
Severity: #warning
