# Note de décision : croissance des vendeurs de la place de marché

**Destinataires :** Direction, Seller Success, Growth, Logistique, Finance

**Objet :** où concentrer l'effort pour relancer la croissance du volume d'affaires

## En bref

Le volume d'affaires (GMV) ne progresse plus en 2018. Deux constats ressortent des données :

1. **Les nouveaux vendeurs démarrent lentement.** Même parmi ceux qui finissent par vendre, deux sur trois ne vendent rien le premier mois. Les vendeurs hors ligne et industriels semblent plus lents, mais sur de petits groupes ; aucun écart n'est détectable entre canaux.
2. **Les acheteurs ne suivent pas les vendeurs.** En 2018, le nombre de vendeurs actifs augmente de 31 % et celui des acheteurs baisse de 10 % : le GMV par vendeur actif baisse de 31 %. Une partie de ce plateau peut venir de l'échantillonnage des commandes.

Nous recommandons de tester un appel d'accompagnement des nouveaux vendeurs, de suivre les acheteurs actifs autant que les vendeurs signés, et de traiter les retards de livraison là où ils naissent, dans le transport.

## Ce que montrent les données

| Constat | Chiffre | Source |
|---|---|---|
| GMV sur la période (janvier 2017 à août 2018) | 13,45 M BRL, entre 0,84 et 0,99 M BRL par mois en 2018, sans progression | Notebook 05 |
| Vendeurs actifs, acheteurs et GMV par vendeur, de janvier à août 2018 | +31 %, -10 %, -31 % ; 97 % à 98 % des acheteurs de chaque mois sont nouveaux | Notebook 05 |
| Vendeurs signés depuis au moins 120 jours qui vendent dès le premier mois, parmi ceux qui vendent | 34,2 % ; première vente en 46,5 jours en médiane | Notebook 03 |
| Même mesure selon le type de lead | Hors ligne 15,0 % (3 sur 20), gros vendeurs en ligne 48,1 % : signal à confirmer (p = 0,15 après correction pour comparaisons multiples) ; aucun écart détectable selon le canal | Notebook 03 |
| Vendeurs qui ne font qu'une commande le premier mois | 42 % sont encore actifs au 3e mois, contre 83 % avec 5 commandes ou plus | Notebook 04 |
| Commandes en retard remises à l'heure par le vendeur | 72 % : le retard naît surtout dans le transport (26 jours au lieu de 7) | Notebook 06 |
| Mauvais avis à partir de 4 jours de retard | 2 sur 3, contre 1 sur 10 pour une livraison à l'heure | Notebook 06 |
| Vendeurs « à risque » (avaient déjà bien vendu, plus de vente depuis environ 7 mois) | 499 vendeurs, 12,5 % du GMV ; la part d'arrêts varie selon la catégorie (sport 33 %, linge de maison 13 %, p = 0,01) | Notebook 07 |

## Décisions proposées

1. **Lancer le test de l'appel « première vente »** (Seller Success, Produit) : un appel dans les 14 jours suivant la signature, avec une liste de contrôle (catalogue en ligne, photos, prix, livraison). 373 vendeurs par groupe, environ 6 mois de signatures, sans lecture des résultats avant la fin. Le plan complet est dans la [fiche d'expérience](fiche_experience.md).
2. **Suivre les acheteurs actifs à côté des vendeurs signés** (Direction, Growth). Si les vendeurs augmentent plus vite que les acheteurs, les ventes par vendeur baissent.
3. **Calculer la date de livraison promise par trajet** et surveiller la durée du transport chaque mois (Logistique). Les pics de retard de février et mars 2018 ont suivi un transport plus lent, et une promesse raccourcie en mars.
4. **Appeler les 499 vendeurs « à risque »**, les arrêts les plus récents et les plus gros GMV d'abord (Seller Success). La liste est prête, avec une action adaptée pour les 152 qui avaient un problème de service.

## Fiabilité et limites

- Les commandes sont un échantillon public : seuls 380 des 842 vendeurs signés y apparaissent. On mesure la vitesse chez les vendeurs qui vendent, et un plancher sur tous les vendeurs signés (17,0 % vendent dans les 30 jours). Les écarts entre groupes sont plus fiables que les niveaux.
- Les contrats ne sont enregistrés qu'à partir de décembre 2017 ; la conversion par canal est mesurée sur les contacts de 2018.
- Les données s'arrêtent en août 2018 et ne contiennent ni coûts ni commissions : le GMV n'est pas un chiffre d'affaires net.
- Les écarts observés sont des associations. Le test est la façon de mesurer une cause.

## Ce dont nous avons besoin

- **Direction :** accord pour le test et un responsable côté Seller Success.
- **Finance :** coût d'un appel et marge par commande, pour calculer le point mort.
- **Logistique :** l'identifiant du transporteur dans les données de livraison, pour comparer les transporteurs.
- **Data Engineering :** relier chaque vendeur signé à toutes ses commandes, enregistrer l'affectation au test et les étapes de démarrage (boutique créée, premier produit publié), décrites dans le [plan de tracking](plan_de_tracking.md).
