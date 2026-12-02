POST {{base}}/api/reservations
{ "adherent": "A-0003", "document": "B-00001" }
HTTP 201
[Asserts]
jsonpath "$.adherent" == "A-0003"
jsonpath "$.document" == "B-00001"

POST {{base}}/api/reservations
{ "adherent": "A-0003", "document": "X-99999" }
HTTP 404
[Asserts]
jsonpath "$.erreur" exists

POST {{base}}/api/reservations
{ "adherent": "A-0003", "document": "V-00001" }
HTTP 409
[Asserts]
jsonpath "$.erreur" exists

POST {{base}}/api/reservations
{ "adherent": "A-0003", "document": "B-00001" }
HTTP 409
[Asserts]
jsonpath "$.erreur" exists

GET {{base}}/api/adherents/A-0003/reservations
HTTP 200
[Asserts]
jsonpath "$[0].adherent" == "A-0003"
jsonpath "$[0].document" == "B-00001"

GET {{base}}/api/adherents/X-99999/reservations
HTTP 404
[Asserts]
jsonpath "$.erreur" exists