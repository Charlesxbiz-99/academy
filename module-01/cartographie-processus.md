# Cartographie du processus : prestation d'automatisation IA

## ## 1. Contexte
Je conçois des automatisations IA sur mesure pour les petites entreprises,
les boutiques en ligne et les créateurs de contenu.
Elles prennent en charge les tâches répétitives (suivi des demandes, relances,
devis) pour que mes clients ne perdent plus de temps ni de clients oubliés,
et se concentrent sur ce qui demande vraiment une attention humaine.
## 2. Règles commerciales
- Paiement : 50 % avant le travail, 50 % avant la livraison finale.
- Révisions : 2 séries incluses, les suivantes sont facturées. Un bug n'est pas une révision.
- Suivi : 1er mois inclus après livraison, puis abonnement mensuel optionnel.
  Inclus : bugs du livré, casse due à un service tiers, questions d'usage.
  Exclu : nouvelles fonctions, autres processus, frais des services du client.

## 3. États du client
nouveau → devis envoyé → acompte payé → travail en cours → aperçu livré
→ révisions → livré final → solde payé → suivi (1 mois) → abonné / terminé

## 4. Automatisations

1. QUAND  un client envoie une demande via le formulaire          [événement]
   ALORS  créer sa fiche (statut = « nouveau »)
          + notifier Charles
          + préparer un brouillon de devis par l'IA (validé par Charles)

2. QUAND  le client paie l'acompte                                [événement]
   ALORS  statut = « travail en cours »
          + notifier Charles de démarrer le travail

3. QUAND  le client demande une révision                          [événement]
   SI     nb_revisions < 2
   ALORS  enregistrer la révision + ajouter 1 à nb_revisions
   SINON  prévenir Charles : révision payante à proposer

4. QUAND  date_livraison + 30 jours est atteinte                  [planifié]
   ALORS  proposer au client l'abonnement de suivi
   SI     il accepte
   ALORS  préparer un forfait de support payant (relu par Charles)
   SINON  envoyer un email de remerciement, statut = « terminé »
## 5. Erreurs et réactions
- Envoi d'email échoué : réessayer 3 fois max, puis prévenir Charles.
- Paiement échoué : prévenir le client (réessayer avec un autre moyen) et Charles.
- Livraison échouée : prévenir Charles.

## 6. Validations humaines (Charles)
- Envoi du devis (l'IA prépare, Charles relit et approuve).
- Toute révision payante proposée au client.
- Tout remboursement.

## 7. Données stockées
nom, email, statut, montant_total, acompte_paye, solde_paye,
nb_revisions, date_livraison, suivi_actif.
Jamais : numéro de carte, mots de passe ou clés du client, données inutiles.