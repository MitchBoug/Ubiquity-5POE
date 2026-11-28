# Patrimoine — successeur de Microsoft Money

Application de finances personnelles **100 % autonome** : un seul dossier, aucune
installation, aucune connexion requise, aucune donnée envoyée sur Internet.
Interface inspirée de la charte graphique d'origine de Microsoft Money (2005) :
barre de titre bleue dégradée, panneau latéral de comptes, registre
Date / Tiers / Catégorie / R / Paiement / Dépôt / Solde, barre d'état.

## Installation sur votre PC (le plus simple)

1. Téléchargez le dossier `patrimoine/` complet (bouton **Code → Download ZIP**,
   puis décompressez).
2. Double-cliquez sur **`Lancer-Patrimoine.bat`** :
   l'application s'ouvre dans une **fenêtre autonome** (sans barre de navigateur),
   comme un vrai logiciel. Elle fonctionne depuis le disque dur, hors ligne.
   - Si Edge manque, le lanceur essaie Chrome ; sinon double-cliquez `index.html`.
3. (Optionnel) Créez un raccourci : clic droit sur `Lancer-Patrimoine.bat`
   → *Envoyer vers → Bureau*.

### Installation en PWA (variante, nécessite un serveur web)

Si le dossier est servi en HTTP(S) (par ex. GitHub Pages), ouvrez l'URL dans
Chrome/Edge puis **menu ⋮ → Installer l'application** : icône dans le menu
Démarrer, fenêtre dédiée, fonctionnement hors ligne (service worker inclus).

## Fonctionnalités

- Comptes illimités (courant, épargne, crédit, espèces) avec soldes en temps réel
- Registre façon Money : saisie rapide (raccourci **N**), pointage **R**, solde courant
- Rapprochement bancaire (solde relevé + écart calculé)
- Virements entre comptes, opérations ventilées (splits)
- Budget mensuel par catégorie (report du mois précédent)
- Factures et échéances récurrentes avec détection des retards
- Calendrier des flux du mois
- Objectifs d'épargne, placements (quantité / PRU / cours) et patrimoine net
- Rapports : donut par catégorie, revenus vs dépenses (6 mois), patrimoine net, top tiers
- Import bancaire **OFX / QFX / QBO / QIF / CSV** (détection par contenu,
  montants français « 1 234,56 », mapping CSV, détection des doublons)
- Règles d'auto-catégorisation
- Export **QIF / CSV / JSON**, sauvegarde et restauration complète
- Multi-devises, code PIN (SHA-256), thème clair (Money d'origine) et sombre

## Import de vos données QIF (depuis Microsoft Money)

1. Dans Money : *Fichier → Exporter → Comptes courants* ou *Comptes d'investissement* (QIF).
2. Dans Patrimoine : onglet **Registre des comptes** → bouton **Importer un fichier bancaire**.
3. Choisissez le fichier `.qif` (tous les fichiers sont acceptés ; le type est détecté
   automatiquement par le contenu).
4. Vérifiez la liste prévisualisée, choisissez le compte de destination, puis **Confirmer l'import**.
   Les doublons déjà présents (même date, tiers, montant) sont ignorés.

## Où sont mes données ?

Dans le navigateur, en local (localStorage), jamais transmises. Pour les
sauvegarder : **Outils → Exporter JSON**. Pour changer de PC : exportez le JSON
puis **Outils → Importer JSON**.
