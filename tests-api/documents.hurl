GET {{base}}/api/documents?titre=miserables
HTTP 200
[Asserts]
jsonpath "$" count == 1
jsonpath "$[0].code" == "L-00001"
jsonpath "$[0].titre" == "Les Misérables"
jsonpath "$[0].type" == "LIVRE"
jsonpath "$[0].disponible" == false

GET {{base}}/api/documents/L-00002
HTTP 200
[Asserts]
jsonpath "$.code" == "L-00002"
jsonpath "$.titre" == "Le Petit Prince"
jsonpath "$.type" == "LIVRE"
jsonpath "$.disponible" == true

GET {{base}}/api/documents/X-99999
HTTP 404
[Asserts]
jsonpath "$.erreur" exists

GET {{base}}/api/documents?titre=ab
HTTP 400
[Asserts]
jsonpath "$.erreur" exists

GET {{base}}/api/documents?titre=germinal
HTTP 200
[Asserts]
duration < 300