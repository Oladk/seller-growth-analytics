# Dictionnaire des KPI

Une seule définition par indicateur. Si un tableau de bord et un notebook ne donnent pas le même chiffre, cette page fait référence.

## Arbre des KPI

L'indicateur principal est le **GMV des vendeurs actifs**. Chaque branche est un levier confié à une équipe. Le notebook 05 montre pourquoi les deux branches comptent : en 2018, les vendeurs actifs augmentent de 31 % mais le GMV par vendeur baisse d'autant, en même temps que les acheteurs reculent.

```mermaid
flowchart TD
    GMV[GMV par mois] --> AS[Vendeurs actifs]
    GMV --> GPS[GMV par vendeur actif]
    AS --> NEW[Nouveaux vendeurs activés]
    AS --> RET[Vendeurs qui restent actifs]
    NEW --> LEADS[Leads qualifiés<br/>Growth / Marketing]
    NEW --> CONV[Conversion lead vers contrat<br/>Sales]
    NEW --> ACT[Première vente en 30 jours<br/>Seller Success, Produit]
    RET --> SRET[Rétention des vendeurs par cohorte<br/>Seller Success]
    GPS --> BUY[Acheteurs actifs par vendeur actif<br/>Growth / Marketing]
    GPS --> BASK[Panier moyen<br/>Growth]
    BUY --> NEWB[Nouveaux acheteurs]
    BUY --> REP[Réachat à 180 jours<br/>Produit, CRM]
    BUY --> LATE[Taux de retard de livraison<br/>Logistique]
    BUY --> REV[Note des avis<br/>Service client]
    BUY --> PAY[Délai d'approbation du paiement<br/>Finance et Paiements]
```

## Définitions

| KPI | Définition | Formule | Grain | Filtres | Limites connues |
|---|---|---|---|---|---|
| Commande valide | Commande ni annulée ni indisponible | `order_status NOT IN ('canceled', 'unavailable')` | Commande | | Le statut est le dernier statut connu |
| GMV | Valeur des marchandises vendues | Somme du `price` des articles des commandes valides, hors frais de port | Article, additionné par période | Fenêtre d'analyse | Pas le revenu net : ni commissions, ni remboursements, ni rétrofacturations dans les données. Les montants payés ne sont pas utilisés (voir le journal des problèmes de données, DI-01) |
| Panier moyen | GMV moyen par commande valide | GMV / commandes valides | Commande | Fenêtre d'analyse | |
| Part des frais de port | Part de ce que paient les clients qui va au transport | frais de port / (GMV + frais de port) | Commande | Fenêtre d'analyse | |
| Acheteurs | Personnes distinctes avec au moins une commande valide | `COUNT(DISTINCT customer_unique_id)` | Client | Fenêtre d'analyse | Jamais `customer_id`, qui change à chaque commande (DI-06) |
| Vendeurs actifs | Vendeurs avec au moins un article dans une commande valide de la période | `COUNT(DISTINCT seller_id)` | Vendeur | Période | |
| Conversion lead vers contrat | Part des leads qualifiés qui signent | contrats / leads, par mois de premier contact | Lead | Leads contactés à partir de janvier 2018 | Les contrats ne sont enregistrés qu'à partir de décembre 2017 (DI-07) |
| Délai de signature | Temps entre le premier contact et le contrat | `won_date - first_contact_date` | Lead | Leads signés | |
| Vendeur visible | Vendeur signé présent dans l'échantillon de commandes | `in_order_sample` | Vendeur signé | | Seuls 380 des 842 vendeurs signés (DI-08) |
| Première vente en N jours (vitesse) | Parmi les vendeurs signés depuis au moins 120 jours qui ont vendu dans ces 120 jours, part dont la première vente valide arrive au plus tard N jours après le contrat | vendeurs vendus en N jours / vendeurs vendus en 120 jours | Vendeur signé | Contrat au moins 120 jours avant le 2018-08-31 | Horizon fixe : sans lui, les contrats récents n'entrent dans l'échantillon que s'ils ont vendu vite (DI-13). Mesure la vitesse chez les vendeurs qui vendent, pas la part de vendeurs qui vendent |
| Première vente en N jours (plancher) | Même chose, sur tous les vendeurs signés | vendeurs activés en N jours / vendeurs signés dont la fenêtre est observée | Vendeur signé | Idem | Compte comme « sans vente » les vendeurs absents de l'échantillon. À n'afficher qu'avec son nom de plancher |
| Délai de première vente | Temps entre le contrat et la première vente valide | `first_sale_at - won_at` | Vendeur signé qui a vendu | | Idem |
| Rétention des vendeurs, mois k | Part d'une cohorte de première vente avec au moins une vente valide k mois plus tard | vendeurs actifs au mois k / taille de la cohorte | Vendeur, par cohorte | | Actif = au moins une vente, quelle que soit sa taille |
| Taux de réachat | Part des acheteurs avec 2 commandes valides ou plus | acheteurs avec 2+ commandes / acheteurs | Client | | |
| Réachat à 180 jours | Part des acheteurs qui repassent commande dans les 180 jours suivant la première | acheteurs avec une 2e commande en 180 jours / acheteurs observés 180 jours | Client | Première commande au moins 180 jours avant la fin des données | 40 % des deuxièmes commandes arrivent dans les 24 heures (paniers scindés) : le vrai réachat les exclut (1,88 % au lieu de 3,15 %) |
| Part de nouveaux acheteurs | Part des acheteurs du mois dont c'est la première commande | nouveaux acheteurs / acheteurs du mois | Client, par mois | Fenêtre d'analyse | |
| GMV par vendeur actif | GMV du mois / vendeurs actifs du mois | | Mois | Fenêtre d'analyse | Baisse si les vendeurs augmentent plus vite que les acheteurs |
| Taux de retard de livraison | Part des commandes livrées après la date promise | `delivered_at::date > estimated_delivery_at::date` | Commande | Commandes livrées | Les derniers mois sous-estiment les retards des commandes encore en route |
| Remise en retard par le vendeur | Part des commandes remises au transporteur après la date limite fixée au vendeur | `shipped_at > shipping_limit_date` | Commande | Commandes livrées | Sépare la part du vendeur de celle du transport (notebook 06) |
| Durée du transport | Jours entre la remise au transporteur et la livraison | `delivered_at - shipped_at` | Commande | Commandes livrées | À suivre par trajet (État du vendeur vers État du client) |
| Taux de mauvais avis | Part des commandes notées avec 1 ou 2 étoiles | avis avec une note <= 2 / commandes notées | Commande | Dernier avis par commande (DI-03) | |
| Délai d'approbation du paiement | Heures entre l'achat et l'approbation du paiement | `approved_at - purchased_at` | Commande | Commandes approuvées | |
| Concentration du GMV | Part du GMV faite par les x % de vendeurs les plus gros | GMV cumulé des vendeurs classés par GMV | Vendeur | Fenêtre d'analyse | |
| Segment RFM | Segment du vendeur selon les quintiles de récence, fréquence et montant | `NTILE(5)` sur chaque critère, puis les règles de `sql/02_marts/08_seller_rfm.sql` | Vendeur | Ventes jusqu'au 2018-08-31 | Deux vendeurs à égalité peuvent tomber dans des quintiles voisins |
