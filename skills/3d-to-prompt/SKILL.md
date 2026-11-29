---
name: 3d-to-prompt
description: Écrit le prompt qui transforme une previz 3D en vidéo réaliste (MAGI 2, Seedance, Kling sur Higgsfield). Use when on a une maquette 3D / blockout et qu'on veut "le prompt", "passer en réaliste", "3d to video". S'arrête au prompt prêt à coller.
---

# 3D → prompt réaliste

Le but : que l'IA **garde le mouvement** de la previz mais **invente le réalisme**. Un prompt qui verrouille la previz ("suis @video1 image par image") donne un rendu parfait, cubique, faux. Un prompt court qui raconte une vraie prise de vue donne du vrai.

Avant d'écrire, lire les exemples dans `references/` : `exemple-v1-rate-partie-1.txt` (3 600 caractères, rendu raté) et `exemple-v2-reussi-partie-1.txt` / `-partie-2.txt` (1 760 caractères, rendu réussi).

## Les 10 techniques

1. **La previz n'est qu'un guide.** "@video1 is a rough 3D blockout, only a guide for camera path, framing and timing… do not copy their look."
2. **Peu de fiches.** 2 images max ; le décor se décrit en mots (voir `fiches-ref`).
3. **Une histoire de tournage.** "Real behind-the-scenes footage from an aerial film shoot." L'IA imagine alors une vraie équipe, de vraies caméras.
4. **Qui tient la caméra, à chaque plan.** Hélicoptère caméra, avion de poursuite, caméra fixée au cockpit, caméra au sol, opérateur à l'épaule.
5. **Une caméra imparfaite.** "Drifts and corrects a little, like a real operator struggling to keep up", "lags a bit behind their moves", "shakes with turbulence".
6. **Les vraies matières, pas "photoréaliste".** Décrire ce qu'on verrait : strates de roche, fissures, poussière, buissons secs, métal mat.
7. **Du poids.** "Small wobbles, wing flex, not perfectly synced with each other."
8. **Le look film.** "35mm film footage, natural motion blur, slight focus breathing, fine grain. No CG, no game look."
9. **Le minutage simple.** "0–5 s: … 5–10 s: cut. …" Un plan = une ligne ou deux.
10. **Le piège : ne jamais nommer ce qu'on ne veut pas voir.** "Camera on a tripod" a mis un trépied dans l'image. Écrire "low camera on the canyon floor".

## Modèle à remplir (une moitié de 10 s)

```
@video1 is a rough 3D blockout, only a guide for camera path, framing, the cut at 5 s and where [LES OBJETS] move. Its [ce qui fait faux : formes simples, lumière plate, objets jouets] are placeholders: do not copy their look. Rebuild everything as real footage.
@image1: [objet ou perso 1, en une ligne : couleur, matière, pas de texte].
@image2: [objet ou perso 2, en une ligne].

Story: real behind-the-scenes footage from [type de tournage]. [Ce qui se passe, où, à quelle heure]. [Qui filme].

0–5 s: shot from [qui tient la caméra], [placement] as in @video1. [L'action]. [L'imperfection de la caméra].
5–10 s: cut. Shot from [qui tient la caméra], [placement] as in @video1. [L'action]. [L'imperfection de la caméra].

[Le décor en vraies matières, 2-3 phrases]. [La lumière]. [Le poids des objets].

Look: 35mm film footage, [focale : long lens compression / wide lens], natural motion blur, slight focus breathing, fine grain. No CG, no game look.
```

## Vérifier avant de coller

- [ ] Moins de 2 000 caractères (l'exemple réussi en fait ~1 760).
- [ ] Aucun mot "authoritative", "exactly", "frame by frame", "lock".
- [ ] Chaque plan dit qui tient la caméra et comment elle est imparfaite.
- [ ] Aucun objet indésirable nommé, même pour dire "sans".
- [ ] Les deux moitiés ont la même histoire, le même décor, le même look (seuls les plans changent).
- [ ] 2 fiches max, chacune décrite en une ligne.

## Résultat

Donner à l'utilisateur, pour chaque moitié : le prompt prêt à coller, la vidéo previz à joindre (`@video1`) et les fiches (`@image1`, `@image2`). Puis il lance la génération dans Higgsfield et recolle les deux moitiés au montage.
