# Charte du projet : croissance des vendeurs

## Contexte

Une place de marché brésilienne met en relation de petits vendeurs et des acheteurs dans tout le pays. Les vendeurs sont acquis par un entonnoir marketing : un vendeur remplit un formulaire sur une page d'atterrissage, un commercial qualifie le lead, un autre signe le contrat. Après la signature, le vendeur doit publier ses produits et commencer à vendre.

La direction veut des KPI fiables et des réponses claires sur quatre points : d'où viennent les bons vendeurs, les vendeurs signés vendent-ils vraiment, pourquoi le chiffre d'affaires ne progresse plus, et qu'est-ce qui pénalise l'expérience des acheteurs. Pour chaque chiffre important, l'analyse cherche la cause, et dit quand aucun écart n'est détecté.

## Questions

Seller Success désigne l'équipe d'accompagnement des vendeurs.


| # | Question | Lecteurs principaux | Notebook |
|---|---|---|---|
| | Premier regard : tables, structure, valeurs manquantes, contrôles de cohérence | Toutes les équipes | 00 |
| Q0 | Peut-on faire confiance aux chiffres ? | Data Engineering, Finance | 01 |
| Q1 | Quels canaux amènent des vendeurs qui signent, et pourquoi certains signent peu ? | Growth / Marketing, Sales | 02 |
| Q2 | Les vendeurs signés vendent-ils, en combien de temps, et qui démarre lentement ? | Seller Success, Produit, Growth | 03 |
| Q3 | Les vendeurs et les acheteurs reviennent-ils ? | Produit, Direction | 04 |
| Q4 | Pourquoi le GMV ne progresse plus, et comment paient les clients ? | Finance et Paiements, Direction | 05 |
| Q5 | D'où viennent les retards de livraison, et que coûtent-ils en avis ? | Logistique et Opérations, Service client, Produit | 06 |
| Q6 | Quels vendeurs Seller Success doit-il appeler en premier, et pourquoi se sont-ils arrêtés ? | Seller Success, Growth / CRM | 07 |
| Q7 | Que faut-il tester en premier ? | Produit, Seller Success, Data Engineering, Finance | 08 |

## Périmètre

- **Inclus :** commandes, articles, paiements, avis, clients, vendeurs et produits (export public d'Olist), et l'entonnoir marketing (leads et contrats signés).
- **Exclus :** les coûts (dépenses marketing, commissions, logistique), les remboursements et rétrofacturations, les événements web ou application. Aucun de ces éléments n'est dans les données.
- **Fenêtre d'analyse :** mois complets de janvier 2017 à août 2018. Date d'observation pour les indicateurs à fenêtre : 31 août 2018.

## Livrables

- Entrepôt SQL (raw, staging, marts), avec des contrôles de qualité relancés à chaque chargement
- Une requête d'extraction SQL par notebook (`sql/03_extractions/`), l'analyse étant faite en Python
- 9 notebooks : un premier regard sur les données, puis un par question, chacun se terminant par des actions pour des équipes nommées
- Dictionnaire des KPI, journal des problèmes de données, notes par équipe, note de décision
- Fiche d'expérience et plan de tracking pour le premier test
- Liste d'actions par vendeur (CSV) pour Seller Success, produite par le notebook 07

## Règles de travail

- Une seule définition par KPI, écrite dans le [dictionnaire des KPI](dictionnaire_des_kpi.md) avant d'être utilisée.
- Chaque problème de données qui change un chiffre va dans le [journal des problèmes de données](journal_des_problemes_de_donnees.md), avec sa règle et son responsable.
- Un résultat n'est dit significatif qu'avec un test et une p-valeur inférieure à 0,05. Les associations ne sont pas présentées comme des causes.
- Chaque taux précise sur quoi il est calculé (son dénominateur) et sur quelle période.
- Quand des groupes n'ont pas eu le même temps d'observation, on les compare sur un horizon fixe.
