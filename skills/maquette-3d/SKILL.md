---
name: maquette-3d
description: Construit une previz 3D (three.js + HyperFrames) qui servira de guide de mouvement à une IA vidéo (MAGI 2, Seedance, Kling). Use when on veut "une maquette 3D", "une previz", "un blockout" d'une scène avant de la passer en vidéo réaliste.
---

# Maquette 3D

Une previz donne à l'IA vidéo **le mouvement et le cadrage, pas le look**. Elle doit être juste (échelle, vitesse, caméra), pas belle. Le rendu réaliste vient après, avec `3d-to-prompt`.

## Étapes

0. **Vérifier les outils** : `bash scripts/verifier.sh` (depuis le dossier de ce skill). Il contrôle node, ffmpeg, three.js et le Chrome de rendu, et répare ce qui manque. S'il ne finit pas par `PRÊT`, suivre ce qu'il dit avant d'aller plus loin.
1. **Découper la scène en plans de 5 s** (20 s = 4 plans). Pour chaque plan, écrire en une ligne : qui tient la caméra, ce qui se passe, une seule action.
2. **Copier le modèle** `assets/scene-modele/` dans le dossier du projet. C'est une scène complète (deux jets dans un canyon, 4 plans) : garder sa structure, remplacer le décor, les objets et les caméras.
3. **Construire en appliquant les 8 règles** ci-dessous.
4. **Vérifier** : `npm run check`, puis regarder des images à 2, 7, 12 et 17 s (`npm run dev` ouvre l'aperçu).
5. **Rendre** : `npx --yes hyperframes@0.8.114 render -o previz.mp4 --fps 25 -q delivery .`
6. **Couper en deux moitiés de 10 s** (les IA vidéo prennent 10 s max) : `bash scripts/couper-en-deux.sh previz.mp4` (script de ce skill).

## Les 8 règles

1. **Formes continues, jamais de boîtes.** L'IA copie les formes : des cubes donnent des falaises cubiques. Faire des parois lisses et continues (le modèle déforme une surface avec du bruit `fbm`).
2. **Vraie échelle, vraie vitesse.** Mètres réels, vitesses réelles (un jet ≈ 150 m/s), focales réalistes (9–60°). Une échelle fausse donne un rendu "maquette".
3. **Une action par plan de 5 s.** Coupes nettes à 5, 10, 15 s. Pas deux choses importantes dans le même plan.
4. **Caméra en retard, avec ressort.** Elle suit l'action avec un temps de retard (`lagged`), un peu de tremblement (`shake`). Jamais de bascule brutale à la verticale (limiter l'inclinaison vers le haut).
5. **Du bruit partout.** ~3 % de variation sur la vitesse, l'altitude, l'inclinaison. Deux objets ne bougent jamais en parfaite synchro.
6. **Lumière placée comme dans le final.** Soleil et brume au bon endroit (ex. soleil derrière la caméra pour un plan face aux objets). Couleurs neutres, pas de textures.
7. **Rien d'inutile dans le cadre.** Tout ce qui est visible sera transformé en objet réel par l'IA.
8. **Formes simples, silhouette juste.** Un jet = fuselage, ailes, dérives, cockpit, pilote. Pas de détails, mais les bonnes proportions.

## Bon à savoir

- Le modèle a une option `DEPTH = true` qui sort une carte de profondeur en gris (utile pour certains outils).
- Durée, taille et coupes se règlent en haut du fichier : `DUR`, `W`, `H`, `CUTS`, et dans `data-duration` du `#root`.
- Les caméras sont des fonctions `shot1(t)`…`shot4(t)` choisies selon `CUTS` dans `renderAt`.
- three.js est inclus dans `vendor/three/` (le modèle n'utilise pas les addons ; si on en ajoute, copier `three/examples/jsm` dans `vendor/three/addons/`).
