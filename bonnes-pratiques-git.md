# Bonnes pratiques Git

## Avant un commit

- Utiliser `git status` pour repérer les fichiers modifiés et non suivis.
- Relire les changements avec `git diff` avant de les ajouter.
- Ne pas inclure de mot de passe, de clé API ou d'autre secret.
- Ajouter uniquement les fichiers liés au changement.

## Messages de commit

Un message doit être court et précis : il indique l'action et ce qui a changé.

- À éviter : `modif`
- À éviter : `Ajout de l'application`
- Préférer : `Ajout des requêtes SQL du cahier 4`
- Préférer : `Création de la page d'accueil du Vélo Solidaire`

Garder les commits petits et cohérents, chacun correspondant à un changement
logique.

## Après un commit

- Vérifier l'historique avec `git log --oneline`.
- Vérifier la branche et les changements avant de pousser sur GitHub.
- Si un ancien message est vague, noter une formulation plus précise.

Le dossier `SQL + Git` n'avait pas d'historique Git avant cet exercice; il n'y
avait donc pas d'anciens messages à reformuler dans ce dépôt.
