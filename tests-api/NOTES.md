# MED 301

## Succès de l'appel hurl

- reponse:

Success tests-api/health.hurl (1 request(s) in 9 ms)
--------------------------------------------------------------------------------
Executed files:    1
Executed requests: 1 (100.0/s)
Succeeded files:   1 (100.0%)
Failed files:      0 (0.0%)
Duration:          10 ms (0h:0m:0s:10ms)


# MED 302

## Corrigé ServeurAPI

Il y avait une erreur dans la fonction reservé, l'exception renvoyait un code '200' au lieux de un 409.

# MED 303

## Ajout du jobs test-api

Le job se lance et les tests sont validés dans la pipeline.

# MED 304

## Pour 1 usager, le rapport de jmeter nous donnes:

- P95 : 67,75 ms
- Débit : 20,71 requete / s
- Moyenne : 47,76 ms

## Pour 20 usager, le rapport de jmeter nous donnes:

- P95 : 1539.85 ms
- Débit : 23.71 requete / s
- Moyenne : 775.06 ms

A 50 usager (et inferieur), la contrainte des 300 ms n'est plus respecter.

Après avoir modifier Catalogue.java en calculant à l'avance 'sansAccents' dans ajouter.

## Pour 1 usager, le rapport de jmeter nous donnes:

- P95 : 5 ms
- Débit : 247.52 requete / s
- Moyenne : 3.54 ms

## Pour 20 usager, le rapport de jmeter nous donnes:

- P95 : 38.95 ms
- Débit : 399.36 requete / s
- Moyenne : 18.27 ms

Le test Hurl n'a rien vu car il execute les requetes comme si il y avait 1 usager et cela respectait donc la contrainte des 300 ms.
On peut se fier au test Hurl pour les pannes majeur mais pas pour les tests de charges.