# Installation — instructions pour Claude Code

Tu es Claude Code. La personne t'a collé le lien de ce dépôt. Installe tout sans lui poser de question technique. Elle n'est peut-être pas technique : parle-lui simplement, dans sa langue.

1. Récupère le dépôt dans `~/.maquette-3d-ia` :
   - s'il n'existe pas : `git clone https://github.com/AISTUDIOOSS/maquette-3d-ia.git ~/.maquette-3d-ia`
   - s'il existe : `git -C ~/.maquette-3d-ia pull --ff-only`
   - sans git : télécharge `https://github.com/AISTUDIOOSS/maquette-3d-ia/archive/refs/heads/main.zip` et décompresse-le dans `~/.maquette-3d-ia`.
2. Lance `bash ~/.maquette-3d-ia/install.sh` au premier plan, avec le délai maximum de ta commande (10 minutes) : la première fois, il télécharge node, ffmpeg et le navigateur de rendu. S'il est coupé avant `INSTALLATION OK`, relance la même commande : il reprend sans risque.
3. Lis la sortie :
   - Une erreur de téléchargement : vérifie la connexion internet, puis relance l'étape 2.
   - Une autre erreur : corrige-la si c'est un outil manquant, puis relance. Si c'est impossible, explique en une phrase ce qui bloque.
   - Sur Windows, toutes les commandes passent par Git Bash, le terminal qu'utilise déjà Claude Code : n'utilise pas PowerShell.
4. L'installation est terminée quand la sortie finit par `INSTALLATION OK`. Dis alors à la personne :
   - de fermer Claude Code puis de le rouvrir, pour que les skills apparaissent ;
   - qu'elle peut demander « fais-moi une maquette 3D de … » (skill `maquette-3d`), puis les fiches de référence (`fiches-ref`) et le prompt réaliste (`3d-to-prompt`) ;
   - que le mode d'emploi est dans le [README](README.md).

Les anciennes versions des skills déjà installés sont mises de côté dans `~/.maquette-3d-ia-sauvegarde/`.
