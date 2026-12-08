# Fiche projet : pourquoi le volume d'affaires d'une place de marché ne progresse plus

*Version courte, à lire en 2 minutes. Le détail est dans le [README](../README.md) et la [note de décision](note_de_decision.md).*

## Le problème

Une place de marché brésilienne (Olist) paie pour attirer de petits vendeurs. En 2018, le volume d'affaires (GMV) stagne. La direction demande : les vendeurs signés vendent-ils vite, d'où viennent les bons vendeurs, et pourquoi la croissance s'arrête ?

**Données :** exports bruts publics, environ 100 000 commandes et 8 000 contacts de vendeurs, de janvier 2017 à août 2018.

## Ce qui a été livré

- Une **note de décision** pour la direction.
- Un **tableau de bord Power BI** de 4 pages (vue d'ensemble, acquisition, rétention, chiffre d'affaires).
- Une **liste de 499 vendeurs à rappeler**, classés par priorité ([notebook 07](../notebooks/07_quels_vendeurs_appeler_en_premier.ipynb)).
- Une **fiche d'expérience** prête à lancer et un **plan de tracking** pour l'équipe data.
- Le travail technique : un entrepôt SQL et 9 notebooks Python, que l'on peut relancer.

## Ce que montrent les données

| Constat | Chiffre |
|---|---|
| Les nouveaux vendeurs démarrent lentement | Parmi ceux qui vendent, 34,2 % seulement vendent dans les 30 jours (médiane : 46,5 jours) |
| Les acheteurs ne suivent pas les vendeurs | En 2018 : vendeurs actifs +31 %, acheteurs -10 %, GMV par vendeur -31 % |
| Le retard de livraison naît dans le transport | 72 % des commandes en retard avaient été remises à l'heure par le vendeur |
| Un retard coûte cher en avis | Dès 4 jours de retard, 2 avis sur 3 sont mauvais |
| Une partie du GMV est en danger | 499 vendeurs sans vente depuis environ 7 mois faisaient 12,5 % du GMV |

![Part des vendeurs signés qui ont fait leur première vente à 30, 60 et 90 jours](../reports/figures/activation_vendeurs.png)

## Les décisions possibles

1. **Tester un appel d'accompagnement** dans les 14 jours après la signature : 373 vendeurs par groupe, environ 6 mois.
2. **Suivre les acheteurs actifs** autant que les vendeurs signés.
3. **Fixer la date de livraison promise par trajet**, à partir du transport réellement observé.
4. **Rappeler les 499 vendeurs à risque**, les plus gros d'abord.

## Limites, dites clairement

- Les commandes sont un échantillon public : les niveaux sont moins fiables que les écarts entre groupes.
- Pas de coûts ni de commissions : le GMV n'est pas un chiffre d'affaires net.
- Les écarts observés sont des associations. Le test proposé sert à mesurer une cause.

## Ce que ce projet montre de ma façon de travailler

Partir de la question de la direction, vérifier les données avant de conclure, chiffrer chaque constat, séparer ce qui est sûr de ce qui reste à confirmer, et finir par des actions confiées à une équipe précise.
