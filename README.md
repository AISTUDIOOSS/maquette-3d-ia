# Maquette 3D IA

Trois skills pour Claude Code qui transforment une idée de scène en vidéo IA réaliste, en passant par une maquette 3D.

L'idée : au lieu de tout demander à l'IA vidéo avec du texte, tu lui donnes une petite maquette 3D (faite en three.js) qui montre **le mouvement et le cadrage**. L'IA vidéo (MAGI 2, Seedance, Kling…) s'occupe du réalisme.

| Skill | Ce qu'il fait |
| --- | --- |
| `maquette-3d` | Construit la maquette 3D animée (three.js), la rend en MP4 et la coupe en deux moitiés de 10 s. |
| `fiches-ref` | Prépare les images de référence (personnage, objet) à joindre à l'IA vidéo. 2 max. |
| `3d-to-prompt` | Écrit le prompt qui transforme la maquette en vidéo réaliste, prêt à coller. |

## Ce qu'il te faut

- [Claude Code](https://claude.com/claude-code) sur Mac, Windows 10/11 ou Linux.
- Un compte sur un outil de vidéo IA qui accepte une vidéo de référence (par exemple MAGI 2 ou Seedance).

Le reste (node, ffmpeg, three.js, le navigateur de rendu) s'installe tout seul.

## Installation

Ouvre Claude Code et colle cette phrase :

```text
Installe les skills Maquette 3D IA : https://github.com/AISTUDIOOSS/maquette-3d-ia — lis INSTALL.md et fais tout.
```

Claude vérifie ce qui manque sur ton ordinateur, l'installe, puis teste la scène modèle. Quand c'est fini, ferme et rouvre Claude Code.

À la main, si tu préfères :

```bash
git clone https://github.com/AISTUDIOOSS/maquette-3d-ia.git ~/.maquette-3d-ia
```

```bash
bash ~/.maquette-3d-ia/install.sh
```

## Utilisation

1. **La maquette** : « Fais-moi une maquette 3D de deux jets qui volent dans un canyon, 20 secondes, 4 plans. »
2. **Les fiches** : « Prépare les fiches de référence pour le pilote et le jet. »
3. **Le prompt** : « Écris le prompt 3d-to-prompt pour les deux moitiés. »

Tu repars avec deux vidéos de 10 s, une ou deux images de référence et deux prompts. Tu les colles dans ton outil de vidéo IA, puis tu recolles les deux moitiés au montage.

## Contenu

```text
install.sh                      installe tout (relançable sans risque)
INSTALL.md                      les étapes que Claude suit pour installer
skills/maquette-3d/             la scène modèle three.js + les scripts de vérification et de découpe
skills/fiches-ref/              les règles des images de référence
skills/3d-to-prompt/            la méthode du prompt + 3 exemples (un raté, un réussi)
```

Les outils vont dans `~/.local/bin` et `~/.maquette-3d-ia-outils`, les skills dans `~/.claude/skills`. Rien n'est installé ailleurs, aucun mot de passe n'est demandé.

## Licence

MIT pour les skills. three.js et les autres outils gardent leur licence : voir [THIRD-PARTY.md](THIRD-PARTY.md).
