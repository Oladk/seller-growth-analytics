# Rapport Power BI

Quatre pages, une par public. Le rapport lit les fichiers Parquet écrits par `sql/04_exports/` et `scripts/run_pipeline.py` : chaque chiffre vient du même SQL que les notebooks, avec les mêmes définitions.

| Page | Pour | Ce qu'elle montre |
|---|---|---|
| Vue d'ensemble | Direction, Logistique | GMV, commandes, panier, acheteurs, vendeurs actifs, retards, note ; GMV par mois ; GMV par vendeur actif ; retards par mois et par État |
| Acquisition et activation | Growth, Sales, Seller Success | Leads et contrats 2018, conversion par canal ; vendeurs suivis et vente dans les 30 jours, par type de lead et par canal |
| Rétention et segments | Produit, Seller Success | Vendeurs encore actifs N mois après leur première vente, par cohorte ; les six segments RFM et leur part du GMV |
| Chiffre d'affaires et paiements | Finance et Paiements | Montant payé et panier moyen par mois, moyens de paiement, délai d'approbation du paiement |

![Vue d'ensemble](screenshots/1_vue_d_ensemble.png)

![Acquisition et activation](screenshots/2_acquisition_et_activation.png)

![Rétention et segments](screenshots/3_retention_et_segments.png)

![Chiffre d'affaires et paiements](screenshots/4_chiffre_d_affaires_et_paiements.png)

## Lecture des graphiques

Même règle que dans les notebooks : un titre qui dit la conclusion, un sous-titre qui dit ce qui est mesuré, et trois couleurs.

- **Gris :** le contexte.
- **Rouge :** ce qui va mal, selon une règle écrite dans le sous-titre et calculée par une mesure DAX (`Couleur ...`). Exemples : un mois de retard à plus de 1,5 fois la moyenne de la période, un canal qui signe moins de la moitié de la moyenne, un paiement approuvé après plus de 24 heures.
- **Vert :** ce qui va bien. Sur la page 2, le vert et le rouge marquent les deux types de lead les plus éloignés dans le notebook 03. Sur 20 vendeurs hors ligne, cet écart reste un signal à confirmer (p = 0,15 après correction pour comparaisons multiples).

Pas de quadrillage, et les barres portent leur valeur, ce qui rend l'axe inutile.

## L'ouvrir

1. Construire d'abord l'entrepôt : `python scripts/run_pipeline.py`. Les fichiers Parquet sont écrits dans `data/exports/`.
2. Ouvrir `seller_growth.pbip` dans Power BI Desktop. Aucun compte Power BI n'est nécessaire.
3. Le paramètre `DataFolder` contient un chemin d'exemple (`C:\chemin\vers\seller-growth-analytics\data\exports\`). Le remplacer par le chemin de `data/exports/` sur votre machine : Accueil > Transformer les données > Modifier les paramètres. Garder la barre oblique inverse finale.
4. Cliquer sur Actualiser.

Le rapport est enregistré au format projet Power BI (PBIP) : le modèle et les pages sont des fichiers texte, donc chaque modification apparaît ligne par ligne dans Git.

## Modèle

Schéma en étoile, le même que dans l'entrepôt :

- Faits : `fct_orders`, `fct_order_items`, `fct_payments`, `fct_seller_funnel`
- Dimensions : `dim_date`, `dim_seller`, `dim_customer`
- Tables d'analyse : `seller_cohorts` et `seller_rfm` (`sql/02_marts/`)

Les commandes sont limitées à la période de janvier 2017 à août 2018, la fenêtre des notebooks. Les mesures DAX suivent le [dictionnaire des KPI](../docs/dictionnaire_des_kpi.md). Par exemple, le GMV additionne le prix des articles des commandes valides, et les acheteurs sont comptés sur `customer_unique_id`.

- **Vendeurs suivis :** vendeurs signés que l'on peut suivre au moins 120 jours après leur contrat et qui vendent dans ces 120 jours (même règle qu'au notebook 03). `Vente en 30 jours` est la part de ces vendeurs qui vendent dans leurs 30 premiers jours. Les groupes de moins de 20 vendeurs ne sont pas affichés.
- **Rétention :** la cohorte de janvier 2017 est retirée, car elle mélange nouveaux et anciens vendeurs (comme au notebook 04). La ligne Total regroupe toutes les cohortes, pondérées par leur taille : 54 % au mois 2 et 34 % au mois 12, contre 53 % et 33 % dans le notebook 04, qui fait une moyenne simple des cohortes.
- **Retards par État :** seuls les États de 1 000 commandes livrées ou plus sont affichés.

## Notes

- Vendeurs actifs (3 029) compte les vendeurs qui ont vendu entre janvier 2017 et août 2018. Les segments (3 053 vendeurs) comprennent tous les vendeurs qui ont vendu jusqu'en août 2018, 2016 compris, comme au notebook 07.
- Les captures viennent d'un Power BI Desktop en anglais : les nombres y suivent le format anglais (13.45M pour 13,45 millions, 97,910 pour 97 910).
