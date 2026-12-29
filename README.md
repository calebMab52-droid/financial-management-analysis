Analyse financière et suivi budgétaire

Projet d'analyse de données financières avec PostgreSQL,SQL et Power BI.

1. Présentation du projet

Ce projet consiste à analyser les dépenses d'une entreprise fictive située au Mali, à suivre l'exécution de ses budgets et à produire des indicateurs permettant de mieux comprendre sa situation financière.

L'objectif est de transformer des données financières brutes en informations utiles à la prise de décision grâce à SQL et à un tableau de bord interactif Power BI.

- Période étudiée : exercice 2026
- Devise : FCFA (XOF)
- Nombre de dépenses : 30

2. Outils et technologies

- PostgreSQL : création et gestion de la base de données.
- SQL : extraction, filtrage, agrégation et jointures.
- Power BI : visualisation et analyse des données.
- DAX : création de mesures et d'indicateurs financiers.

3. Structure de la base de données

La base de données comporte cinq tables :

Table| Description
"departements"| Informations sur les départements
"employes"| Informations sur les employés
"fournisseurs"| Informations sur les fournisseurs
"budgets"| Budgets annuels par département
"depenses"| Enregistrement des dépenses

Les relations entre ces tables permettent de croiser les informations et de réaliser des analyses financières.

4. Analyse SQL : exemples de requêtes

Dix questions métier ont été traitées. Voici quelques exemples représentatifs.

A. Filtrage des dépenses payées

Identifier les dépenses dont le statut est « Payée ».

SELECT id_depense, date_depense, libelle, montant, statut
FROM depenses
WHERE statut = 'Payée'
ORDER BY date_depense DESC;

B. Agrégation : total des dépenses payées

Calculer le montant total des dépenses effectivement payées.

SELECT SUM(montant) AS total_depenses_payees
FROM depenses
WHERE statut = 'Payée';

Résultat : 11 345 000 FCFA

C. Regroupement : dépenses par statut

Compter le nombre de dépenses pour chaque statut.

SELECT statut, COUNT(*) AS nombre_depenses
FROM depenses
GROUP BY statut
ORDER BY nombre_depenses DESC;

D. Jointure : dépenses payées par département

Analyser les dépenses payées en fonction des départements.

SELECT d.nom_departement,
       SUM(x.montant) AS total_depenses
FROM depenses x
JOIN departements d
ON d.id_departement = x.id_departement
WHERE x.statut = 'Payée'
GROUP BY d.nom_departement
ORDER BY total_depenses DESC;

E. Filtrage des groupes avec HAVING

Identifier les départements ayant enregistré plus d'une dépense.

SELECT d.nom_departement,
       COUNT(*) AS nombre_depenses
FROM depenses x
JOIN departements d
ON d.id_departement = x.id_departement
GROUP BY d.nom_departement
HAVING COUNT(*) > 1
ORDER BY nombre_depenses DESC;

Le fichier SQL du dépôt contient les autres requêtes, notamment les analyses des fournisseurs, des catégories et de la consommation budgétaire.

5. Principaux indicateurs financiers

Indicateur| Montant
Budget total| 187 500 000 FCFA
Dépenses payées| 11 345 000 FCFA
Dépenses en attente| 6 085 000 FCFA
Dépenses rejetées| 480 000 FCFA
Total des dépenses enregistrées| 17 910 000 FCFA
Dépenses engagées (payées + en attente)| 17 430 000 FCFA
Budget disponible| 170 070 000 FCFA
Taux d'engagement budgétaire| 9,30 %

Le taux d'engagement correspond aux dépenses payées et en attente rapportées au budget total.

6. Aperçu du tableau de bord Power BI

Synthèse financière

<img width="541" height="763" alt="WhatsApp Image 2026-12-29 at 17 44 17" src="https://github.com/user-attachments/assets/e8ed8db1-af5f-4314-a0ae-32d16d651029" />


Analyse détaillée

<img width="716" height="750" alt="WhatsApp Image 2026-12-29 at 17 44 17 (1)" src="https://github.com/user-attachments/assets/0957d0ca-7a13-41ca-8a63-4c1da90b7709" />


Le tableau de bord comprend :

- Des indicateurs clés de performance (KPI).
- Des filtres par département et par période.
- Une analyse des dépenses par statut et par catégorie.
- Un suivi des dépenses par département.
- Un classement des cinq principaux fournisseurs.
- Un tableau détaillé des opérations.

7. Compétences mises en pratique

- Création et exploration d'une base de données relationnelle.
- Requêtes SQL : SELECT, WHERE, ORDER BY et LIMIT.
- Fonctions d'agrégation : COUNT, SUM, AVG, MIN et MAX.
- Regroupement avec GROUP BY et HAVING.
- Jointures entre plusieurs tables.
- Analyse financière et suivi budgétaire.
- Modélisation et mesures DAX.
- Création de tableaux de bord interactifs avec Power BI.

8. Conclusion

Ce projet m'a permis de mettre en pratique SQL et Power BI dans un contexte de gestion financière, depuis l'exploitation d'une base de données relationnelle jusqu'à la création d'un tableau de bord destiné au suivi budgétaire.

Note : les données utilisées dans ce projet sont fictives et ont une finalité pédagogique.
