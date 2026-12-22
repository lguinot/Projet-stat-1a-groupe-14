---
title: "L'origine socio-économique et culturelle des parents influence-t-elle la réussite scolaire des élèves ?"
output: github_document
---

# Problématique

L'origine socio-économique et culturelle des parents influence-t-elle la réussite scolaire des élèves ?

## Préjugé

Corrélation à première vue, mais cela peut dépendre de l'éducation (reste à prouver cela avec les données).

# 1. Données utilisées

On est parti de la base de données commune puis on a extrait les données françaises (`PISA_FR`).

Pour cela, nous avons sélectionné les données suivantes par ordre de traitement prioritaire :

## Extrait des questions pertinentes

- **ST259** : classement de la famille sur une échelle sociale (10 sont les familles ayant le meilleur statut économique : études / revenu / …).
- **PV1 à PV10** : estimation du niveau des élèves dans les différentes matières (hypothèse que l'estimation est correcte).
- **ST250 / ST254** : équipement de la maison en matériel informatique / ...
- **ST005 / ST007** : niveau d'étude / compétences des parents.
- **ST256** : nombre de livres à la maison qui peuvent aider pour les études.
- **ST297** : si les parents font suivre des cours particuliers à l'élève.
- **ST300** : si la famille prône les études et soutient les élèves.
- **ST324** : si la famille met une pression à l'élève concernant certaines études.
- **ST019** : pays de naissance de l'élève / père / mère.
- **ST251** : moyen de transport pour aller à l'école.

# 2. Extension : période du Covid

En cas de crise, quel type de famille s'en sort le mieux ?

Variables supplémentaires :

- **ST351**
- **ST352**
- **ST353**

# 3. Objectif de l'étude

Étudier les relations entre :

- L'origine socio-économique des parents.
- Le niveau culturel et scolaire des parents.
- Les ressources disponibles à la maison.
- Le soutien familial.
- La réussite scolaire des élèves.

L'objectif final est de vérifier si l'environnement familial influence les résultats scolaires et s'il peut expliquer certaines inégalités de réussite.
