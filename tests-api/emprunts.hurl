POST {{base}}/api/emprunts
{ "adherent": "A-0002", "document": "L-00002" }
HTTP 201
[Asserts]
jsonpath "$.document" == "L-00002"

POST {{base}}/api/emprunts
{ "adherent": "A-0002" }
HTTP 400
[Asserts]
jsonpath "$.erreur" exists

POST {{base}}/api/emprunts
{ "adherent": "A-0002", "document": "X-99999" }
HTTP 404
[Asserts]
jsonpath "$.erreur" exists

POST {{base}}/api/emprunts
{ "adherent": "A-0002", "document": "L-00001" }
HTTP 409
[Asserts]
jsonpath "$.erreur" exists