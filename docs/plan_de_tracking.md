# Plan de tracking : de la signature à la première vente

Aujourd'hui, on ne voit que deux points du parcours d'un vendeur : le contrat et la première vente. Entre les deux, la première vente arrive en 46,5 jours en médiane chez les vendeurs qui vendent, et 462 des 842 vendeurs signés n'apparaissent pas du tout dans les commandes. Le notebook 03 ne trouve aucun écart de qualité entre les fiches des vendeurs lents et rapides, parmi les produits vendus : on ne sait pas encore à quelle étape ils bloquent. Ces événements le montreraient. Ils sont aussi nécessaires pour lire le test décrit dans la [fiche d'expérience](fiche_experience.md).

## Événements

| Événement | Quand il se déclenche | Propriétés | Sert à |
|---|---|---|---|
| `contract_signed` | Le contrat est marqué signé dans le CRM | seller_id, sr_id, lead_type, business_segment, origin, signed_at | Point de départ de chaque fenêtre d'activation |
| `experiment_assigned` | À la signature, pendant un test | seller_id, experiment_id, variant, assigned_at | Analyse du test, contrôle de la répartition des groupes |
| `onboarding_call_done` | Seller Success enregistre l'appel | seller_id, called_at, duration_min, checklist_items_done | Garde-fou du test et respect du protocole |
| `store_created` | Le vendeur termine le profil de sa boutique | seller_id, created_at | Étape 1 du parcours |
| `first_product_published` | Le premier produit est en ligne | seller_id, product_id, category, published_at | Étape 2 du parcours |
| `shipping_configured` | Les options de livraison sont enregistrées | seller_id, carrier, configured_at | Étape 3 du parcours |
| `first_order_received` | Première commande avec un article de ce vendeur | seller_id, order_id, received_at | Activation (déjà calculable aujourd'hui) |
| `payment_approved` / `payment_failed` | Le statut du paiement change | order_id, payment_type, installments, status, reason, at | Taux de réussite des paiements par moyen |
| `seller_payout_sent` | L'argent est versé au vendeur | seller_id, amount, currency, sent_at | Délai de versement, un facteur de confiance des vendeurs |

## Règles

- Un seul `seller_id` partout, le même que dans les données de commandes.
- Horodatages en UTC, avec le fuseau horaire indiqué dans le catalogue de données (voir DI-05 dans le [journal des problèmes de données](journal_des_problemes_de_donnees.md)).
- Chaque événement est testé sur un vendeur de test avant la mise en production, et son volume quotidien est surveillé.

## Ce que cela permet

| Question | Aujourd'hui | Avec ces événements |
|---|---|---|
| Où les vendeurs signés s'arrêtent-ils ? | Inconnu | Part qui atteint chaque étape, et temps entre les étapes |
| L'appel d'accompagnement a-t-il marché ? | Seulement le résultat final | L'étape que l'appel améliore |
| Quels moyens de paiement échouent ? | Invisible | Taux et motif d'échec par moyen |
