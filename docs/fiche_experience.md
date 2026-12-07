# Fiche d'expérience : l'appel « première vente »

Écrite avant le lancement. Les résultats seront lus par rapport à ce plan. Dimensionnement et raisonnement : [notebook 08](../notebooks/08_quel_test_lancer_en_premier.ipynb).

## 1. Le changement

- **Ce qui change :** dans les 14 jours qui suivent la signature, un membre de Seller Success appelle le nouveau vendeur et passe une liste de contrôle : catalogue en ligne, photos, prix, livraison paramétrée.
- **Qui est dans le test :** chaque vendeur qui signe un contrat pendant la période de test.
- **Responsable :** Seller Success, avec Produit.

## 2. Hypothèse

> Si les nouveaux vendeurs reçoivent un appel « première vente » dans leurs 14 premiers jours, alors la part de ceux qui vendent dans les 30 jours augmentera d'environ 10 points (de 34 % à 44 % chez les vendeurs qui vendent), parce que l'appel couvre les étapes que les données ne montrent pas (catalogue, prix, livraison). Parmi les produits vendus, les fiches des vendeurs lents ne sont pas moins bonnes (notebook 03) : on ne sait pas encore à quelle étape ils bloquent.

## 3. Indicateurs

| Rôle | Indicateur | Définition | Sens attendu |
|---|---|---|---|
| Principal | Première vente en 30 jours | Première vente valide au plus tard 30 jours après le contrat ([dictionnaire des KPI](dictionnaire_des_kpi.md)) | Hausse |
| Garde-fou | Taux d'annulation des 10 premières commandes du vendeur | Commandes annulées / commandes | Ne doit pas monter |
| Garde-fou | Heures d'accompagnement par nouveau vendeur | Temps d'appel enregistré | Dans le budget convenu avec la Finance |
| Secondaire | Première vente en 60 jours | Comme ci-dessus, sur 60 jours | Hausse |
| Secondaire | Vendeur encore actif au 3e mois | Au moins une vente le 3e mois après la première (notebook 04) | Hausse |
| Secondaire | GMV des 90 premiers jours | Somme du prix des articles des commandes valides | Hausse |

## 4. Conception

| Élément | Choix |
|---|---|
| Unité de randomisation | Vendeur signé, affecté à la signature |
| Répartition | 50/50, au hasard, stratifiée par type de lead (en ligne, hors ligne, industriel), le facteur où l'écart observé est le plus grand (signal à confirmer) |
| Seuil de significativité | 5 %, bilatéral |
| Puissance | 80 % |
| Taux de départ | Inconnu, entre 17,0 % (plancher, tous les vendeurs signés) et 34,2 % (vendeurs qui vendent, signés depuis au moins 120 jours). On retient le cas le plus exigeant, 34,2 %, à recalculer sur les données internes |
| Plus petit effet qui justifie d'agir | +10 points |
| Vendeurs nécessaires | 373 par groupe, 746 au total (266 par groupe si le taux de départ est de 17,0 %) |
| Durée | Environ 6 mois de contrats (5,6 mois à 132 contrats par mois), plus 30 jours pour observer les derniers vendeurs |

Pour comparaison : un gain de 15 points demanderait 2,6 mois, un gain de 5 points 22 mois. Arrêté après 2 mois, le test n'aurait que 39 % de chances de voir un vrai gain de 10 points.

## 5. Règle de décision (fixée avant le lancement)

- **Généraliser à tous les nouveaux vendeurs** si la première vente en 30 jours augmente, que l'intervalle de confiance à 95 % de la différence reste au-dessus de 0, et que les garde-fous restent dans leurs limites.
- **Lecture secondaire par type de lead :** les vendeurs hors ligne semblent les plus lents (3 sur 20, signal à confirmer : 15,0 % le premier mois, contre 48,1 % pour les gros vendeurs en ligne). Si le résultat global n'est pas concluant mais que ce groupe montre un gain net, c'est une piste pour un second test, pas une décision.
- **Arrêter** si le garde-fou sur les annulations se dégrade.

## 6. Contrôles pendant le test (aucune décision sur ces points)

- Contrôle hebdomadaire de la répartition des groupes sur l'indicateur d'affectation
- Part des vendeurs du groupe « appel » réellement appelés dans les 14 jours (si elle est basse, le test mesure l'offre d'un appel, pas l'appel)
- Aucune lecture de l'indicateur principal avant la date de fin prévue

## 7. Coût et valeur (pour la Finance)

Le test donne deux chiffres : le nombre de vendeurs activés en plus pour 100 vendeurs signés, et le GMV d'un vendeur activé sur ses 90 premiers jours. Avec le coût d'un appel (temps de Seller Success), on obtient le point mort avant de décider de généraliser.

## 8. Validation

| Équipe | Nom | Date |
|---|---|---|
| Seller Success | | |
| Produit | | |
| Data | | |
| Finance | | |
