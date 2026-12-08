# Croissance des vendeurs d'une place de marché : la première vente arrive tard

**La question de la direction :** la place de marché paie pour attirer de petits vendeurs et les fait signer. Les vendeurs signés vendent-ils vite, d'où viennent les bons vendeurs, et pourquoi le volume d'affaires (GMV) ne progresse plus en 2018 ?

*Pressé ? La [fiche d'une page](docs/fiche_1_page.md) résume le projet en 2 minutes.*

Ce dépôt y répond à partir des exports bruts d'une place de marché brésilienne (environ 100 000 commandes et 8 000 leads vendeurs) : un entrepôt SQL, une extraction SQL par question, puis l'analyse en Python dans neuf notebooks.

Constat principal : parmi les vendeurs signés qui vendent, un sur trois seulement fait sa première vente observée dans les 30 jours (34,2 %, médiane 46,5 jours). Et en 2018, les vendeurs actifs augmentent de 31 % pendant que les acheteurs baissent de 10 % : le GMV par vendeur actif baisse de 31 %.

![Part des vendeurs signés qui ont fait leur première vente à 30, 60 et 90 jours](reports/figures/activation_vendeurs.png)

## Résultats clés

| Domaine | Résultat | Notebook |
|---|---|---|
| Activation | 34,2 % des vendeurs qui vendent le font dans les 30 jours ; plancher de 17,0 % sur tous les vendeurs signés. Les vendeurs hors ligne semblent plus lents (15,0 % contre 48,1 % pour les gros vendeurs en ligne), mais sur 20 vendeurs : signal à confirmer. Aucun écart détectable entre canaux | [03](notebooks/03_les_vendeurs_signes_vendent_ils.ipynb) |
| Croissance | 13,45 millions de BRL de GMV sur 20 mois. Le plateau de 2018 va de pair avec la baisse des acheteurs (-10 %) alors que les vendeurs actifs progressent (+31 %) | [05](notebooks/05_chiffre_d_affaires_et_paiements.ipynb) |
| Acquisition | 13,0 % des leads de 2018 signent, 6,3 % pour les réseaux sociaux, et 71 % de leurs leads arrivent sur deux pages peu performantes | [02](notebooks/02_quels_canaux_signent_des_vendeurs.ipynb) |
| Livraison | 72 % des commandes en retard avaient été remises à l'heure par le vendeur : le retard naît surtout dans le transport. Dès 4 jours de retard, deux avis sur trois sont mauvais | [06](notebooks/06_retards_de_livraison_et_avis_clients.ipynb) |
| Rétention | 57 % des vendeurs vendent encore le mois suivant. Le vrai réachat des acheteurs est de 1,88 % en 6 mois ; il varie plus selon la catégorie (1,0 % à 2,5 %) que selon la note ou le retard (environ un demi-point) | [04](notebooks/04_les_vendeurs_et_acheteurs_reviennent_ils.ipynb) |
| Segments | 10 % des vendeurs font 67,3 % du GMV. 499 vendeurs « à risque », sans vente depuis environ 7 mois, en faisaient 12,5 % | [07](notebooks/07_quels_vendeurs_appeler_en_premier.ipynb) |

**Recommandations**

1. **Seller Success :** appeler chaque nouveau vendeur dans ses 14 premiers jours, et le mesurer par un test : 373 vendeurs par groupe, environ 6 mois de contrats ([notebook 08](notebooks/08_quel_test_lancer_en_premier.ipynb), [fiche d'expérience](docs/fiche_experience.md)). Appeler aussi les 499 vendeurs « à risque », les plus gros d'abord.
2. **Direction :** suivre les acheteurs actifs à côté des vendeurs signés.
3. **Logistique :** calculer la date promise par trajet, à partir du transport réellement observé.
4. **Data Engineering :** relier chaque vendeur signé à toutes ses commandes et enregistrer les étapes entre le contrat et la première vente ([plan de tracking](docs/plan_de_tracking.md)).

## Tableau de bord

Un rapport Power BI de quatre pages (Vue d'ensemble, Acquisition et activation, Rétention et segments, Chiffre d'affaires et paiements) lit les exports Parquet de l'entrepôt. Captures, modèle et mode d'emploi : [dashboard/](dashboard/README.md).

![Vue d'ensemble Power BI](dashboard/screenshots/1_vue_d_ensemble.png)

## Le cas

Olist est une place de marché brésilienne qui permet à de petites boutiques de vendre sur les grands sites de commerce en ligne. Les vendeurs arrivent par un entonnoir : un vendeur remplit un formulaire sur une page d'atterrissage (lead qualifié par le marketing), un commercial le qualifie, un autre signe le contrat. La direction demande : d'où viennent les bons vendeurs, les vendeurs signés vendent-ils vraiment, pourquoi le chiffre d'affaires ne progresse plus, et qu'est-ce qui pénalise les acheteurs ?

## Les notebooks

| # | Question | Lecteurs |
|---|---|---|
| [00](notebooks/00_premier_regard_sur_les_donnees.ipynb) | Premier regard : tables, structure, valeurs manquantes, contrôles de cohérence | Toutes les équipes |
| [01](notebooks/01_fiabilite_des_donnees.ipynb) | Les données sont-elles fiables ? Rapprochement des paiements, dates incohérentes | Data Engineering, Finance |
| [02](notebooks/02_quels_canaux_signent_des_vendeurs.ipynb) | Quels canaux amènent des vendeurs qui signent, et pourquoi certains signent peu ? | Growth / Marketing, Sales |
| [03](notebooks/03_les_vendeurs_signes_vendent_ils.ipynb) | Les vendeurs signés vendent-ils, en combien de temps, et qui démarre lentement ? | Seller Success, Produit |
| [04](notebooks/04_les_vendeurs_et_acheteurs_reviennent_ils.ipynb) | Les vendeurs et les acheteurs reviennent-ils ? | Produit, Direction |
| [05](notebooks/05_chiffre_d_affaires_et_paiements.ipynb) | Pourquoi le GMV ne progresse plus, et comment paient les clients ? | Finance et Paiements, Direction |
| [06](notebooks/06_retards_de_livraison_et_avis_clients.ipynb) | D'où viennent les retards de livraison, et que coûtent-ils en avis ? | Logistique, Service client |
| [07](notebooks/07_quels_vendeurs_appeler_en_premier.ipynb) | Quels vendeurs développer, aider ou reconquérir ? | Seller Success, Growth / CRM |
| [08](notebooks/08_quel_test_lancer_en_premier.ipynb) | Quel test lancer en premier, et de quelle taille ? | Produit, Finance |

Chaque notebook suit le même ordre : la question, l'extraction SQL, les chiffres, puis **pourquoi** (des hypothèses testées une par une, y compris celles qui sont écartées), ce qu'on en fait, et les limites. Une page de synthèse par équipe se trouve dans les [notes par équipe](docs/notes_par_equipe.md), et la version courte pour la direction dans la [note de décision](docs/note_de_decision.md).

## Méthode

**SQL pour préparer et extraire, Python pour analyser.** DuckDB construit l'entrepôt à partir des CSV bruts : copie typée, nettoyage, modèle en étoile, contrôles bloquants. Chaque notebook lit ensuite, par une requête de `sql/03_extractions/`, exactement les lignes dont il a besoin, puis fait l'analyse en Python (pandas, scipy, statsmodels, matplotlib, seaborn). Le SQL reste proche de PostgreSQL.

```mermaid
flowchart LR
    A[10 exports CSV<br/>commandes, paiements, avis,<br/>vendeurs, leads, contrats] --> B[sql/00_raw<br/>copie typée]
    B --> C[sql/01_staging<br/>règles de nettoyage]
    C --> D[sql/02_marts<br/>modèle en étoile, RFM, cohortes]
    D --> E[sql/checks<br/>contrôles bloquants]
    D --> F[sql/03_extractions<br/>les données de chaque question]
    D --> G[sql/04_exports<br/>Parquet pour Power BI]
    F --> H[9 notebooks Python<br/>analyse, graphiques, actions]
```

**Modèle de données (marts) :** `fct_orders`, `fct_order_items`, `fct_payments`, `fct_seller_funnel` (une ligne par lead, du premier contact à la première vente), `dim_seller`, `dim_customer`, `dim_date`, plus `seller_rfm` (segments) et `seller_cohorts` (rétention) pour Power BI.

**Statistiques simples :** intervalles de confiance de Wilson, test de deux proportions, khi-deux, test exact de Fisher, Mann-Whitney, corrélation de rang, et calcul standard de taille d'échantillon et de puissance (`statsmodels`).

**Les règles qui changent les chiffres** (toutes dans le [journal des problèmes de données](docs/journal_des_problemes_de_donnees.md)) :

- Les clients sont comptés sur `customer_unique_id`. Sur `customer_id`, la part de clients avec plus d'une commande serait de 0 % au lieu de 3,04 % sur toute la période.
- La vitesse de la première vente est mesurée sur les vendeurs signés depuis au moins 120 jours. Sans cet horizon fixe, les contrats récents n'apparaissent que s'ils ont vendu vite, et le résultat est trop optimiste (90 % pour les contrats de juillet 2018).
- Seuls 380 des 842 vendeurs signés apparaissent dans les commandes publiées. On mesure donc la vitesse chez les vendeurs qui vendent, et un plancher sur tous les vendeurs signés (17,0 % à 30 jours).
- La conversion par canal utilise les leads de 2018, car les contrats ne sont enregistrés qu'à partir de décembre 2017.
- Le GMV utilise le prix des articles, car 250 commandes ne concordent pas avec leurs paiements.
- Le réachat exclut les deuxièmes commandes passées dans les 24 heures (paniers scindés).

## Transposer à une place de marché numérique africaine

Les mêmes questions se posent pour une plateforme où des créateurs vendent des produits numériques et où les acheteurs paient par Mobile Money, comme dans une grande partie de l'Afrique francophone :

- **L'activation reste l'indicateur clé :** délai entre l'inscription et la première vente, et les étapes intermédiaires (boutique créée, premier produit publié, premier lien de paiement partagé).
- **Le boleto se comporte comme une demande de paiement Mobile Money :** l'acheteur confirme plus tard, ou jamais. Le délai de confirmation et la part de demandes jamais confirmées deviennent des KPI centraux pour la Finance, par opérateur.
- **Les échecs de paiement remplacent le paiement en plusieurs fois :** le chapitre sur les moyens de paiement devient un chapitre sur le taux de réussite des paiements, par opérateur et par pays.
- **Le retard de livraison devient un retard de versement :** pour un produit numérique, l'acheteur reçoit le fichier tout de suite ; la confiance du vendeur dépend de la vitesse à laquelle il est payé.
- **L'équilibre entre vendeurs et acheteurs** se pilote de la même façon : plus de créateurs sans plus d'acheteurs, c'est moins de ventes par créateur.

## Carte du dépôt

```
├── notebooks/            9 notebooks, de 00 à 08, exécutés avec leurs sorties
├── dashboard/            rapport Power BI (projet PBIP) et captures
├── sql/
│   ├── 00_raw/           chargement des CSV avec des types explicites
│   ├── 01_staging/       règles de nettoyage, une vue par source
│   ├── 02_marts/         modèle en étoile, segments RFM, cohortes
│   ├── 03_extractions/   les données de chaque notebook
│   ├── 04_exports/       fichiers Parquet pour Power BI
│   └── checks/           contrôles de qualité relancés à chaque chargement
├── docs/                 charte du projet, dictionnaire des KPI, journal des problèmes de données,
│                         notes par équipe, note de décision, fiche d'expérience, plan de tracking
├── reports/              graphiques des notebooks (la liste d'actions des vendeurs, un CSV, est créée par le notebook 07)
└── scripts/              téléchargement, construction de l'entrepôt, relance complète
```

## Relancer l'analyse

```bash
python -m venv .venv              # macOS ou Linux : python3 -m venv .venv
.venv\Scripts\Activate.ps1        # Windows PowerShell (cmd : .venv\Scripts\activate.bat ; macOS ou Linux : source .venv/bin/activate)
pip install -r requirements.txt
python scripts/run_all.py         # télécharge les données, construit l'entrepôt, exécute les 9 notebooks
```

Le téléchargement passe par l'API Kaggle, qui demande un compte Kaggle gratuit et un jeton d'API ([instructions](https://www.kaggle.com/docs/api)). `scripts/run_pipeline.py` seul reconstruit l'entrepôt et s'arrête si un contrôle bloquant échoue.

## Limites

- Les données couvrent 2016 à 2018. L'intérêt est dans la méthode : vérifier les données, définir chaque KPI une seule fois, corriger les biais d'observation, chercher la cause d'un chiffre, et transformer les résultats en actions par équipe.
- Les leads sont un échantillon de 8 000, et les commandes un échantillon public. Les comparaisons entre groupes sont plus fiables que les niveaux.
- Pas de coûts, de commissions ni de remboursements : le GMV n'est pas le revenu net, et les canaux ne peuvent pas être comparés sur le coût par vendeur.
- Seuls 380 des 842 vendeurs signés apparaissent dans les commandes publiées. 34,2 % et 46,5 jours portent sur la première vente **observée** : un vendeur a pu vendre plus tôt hors de l'échantillon, et les vendeurs visibles sont plutôt ceux qui vendent beaucoup. Ce sont des ordres de grandeur, encadrés par le plancher.
- Les écarts entre canaux, profils et segments sont des associations, souvent sur de petits groupes. Le test du notebook 08 est la façon de mesurer une cause.

## Données

Brazilian E-Commerce Public Dataset by Olist et Marketing Funnel by Olist, publiés par Olist sur Kaggle sous licence CC BY-NC-SA 4.0 :

- <https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce>
- <https://www.kaggle.com/datasets/olistbr/marketing-funnel-olist>

Les données ne sont pas incluses dans ce dépôt. `scripts/get_data.py` les télécharge depuis la source.

Code et documentation : licence MIT.

## Auteur

Ronald Oladé Dossou-Kohi, data analyst, Cotonou. [LinkedIn](https://www.linkedin.com/in/ronald-dossoukohi) · [GitHub](https://github.com/Oladk)
