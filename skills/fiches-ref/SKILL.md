---
name: fiches-ref
description: Prépare les images de référence (personnage, objet) à donner à une IA vidéo avec une previz 3D. Use when on veut "une fiche perso", "une fiche objet", "une image de ref" pour MAGI 2, Seedance ou Kling.
---

# Fiches de référence

Une fiche montre à l'IA **à quoi ressemble** un personnage ou un objet. La previz donne le mouvement, le prompt donne l'ambiance, la fiche donne l'apparence.

## La règle d'or : le moins de fiches possible

Une fiche seulement pour ce que le texte ne sait pas décrire : un visage, un modèle précis d'avion, une tenue. Le décor (canyon, ville, forêt) se décrit en mots : **pas de fiche décor**. Plus il y a d'images, plus l'IA les recopie et moins le résultat est naturel (dans l'exemple du canyon, retirer la fiche décor a tout débloqué).

En pratique : **2 fiches max** pour une scène.

## Fiche personnage

- Sur fond blanc uni, lumière douce et neutre.
- À gauche : le visage en grand. À droite : le corps entier de face et de profil.
- Rien d'autre : pas de texte, pas de logo, pas de décor, pas d'accessoire en trop.
- Même tenue que dans la scène (casque, combinaison…).

## Fiche objet (véhicule, produit, accessoire)

- Fond blanc uni, l'objet entier, jamais coupé.
- 3 vues : 3/4 avant, profil, dessus (ou 3/4 arrière si plus utile).
- Couleur et matière réelles (peinture mate, métal brossé…). Pas de marquages, numéros ni texte, sauf s'ils doivent apparaître.

## Générer la fiche

Avec un générateur d'images (Nano Banana, GPT Image, Seedream…), demander par exemple :

> Character reference sheet on a plain white background, soft even studio light. Left: large close-up of the face. Right: full body front view and side view. Same outfit in all views. No text, no logo, no props, no background.

Vérifier avant de l'utiliser : mêmes détails dans toutes les vues, proportions justes, rien de coupé.

## Dans le prompt

Chaque fiche a une ligne courte qui dit ce qu'elle apporte, rien de plus :
`@image1: the real fighter jet. Grey twin-tail jet, matte grey paint, no markings.`
