#!/bin/bash
# Vérifie tout ce qu'il faut pour faire une maquette 3D : node, ffmpeg, three.js, le Chrome de rendu.
# Répare ce qui manque quand c'est possible. usage : bash verifier.sh
set -uo pipefail
ICI=$(cd "$(dirname "$0")/.." && pwd)
THREE="$ICI/assets/scene-modele/vendor/three"; VERSION_THREE=0.181.0; HF=hyperframes@0.8.114
export PATH="$HOME/.local/bin:$PATH"
ok() { printf '  ✓ %s\n' "$1"; }
manque() { printf '\n✗ %s\n' "$1"; echo "Relance l'installation : bash ~/.maquette-3d-ia/install.sh"; exit 1; }

command -v node >/dev/null && command -v npx >/dev/null && ok "node $(node -v)" || manque "node manque"
command -v ffmpeg >/dev/null && command -v ffprobe >/dev/null && ok "ffmpeg" || manque "ffmpeg manque"
mkdir -p "$THREE"
for f in three.module.js three.core.js; do
  if [ ! -s "$THREE/$f" ]; then
    curl -fsSL -o "$THREE/$f" "https://cdn.jsdelivr.net/npm/three@$VERSION_THREE/build/$f" || manque "three.js n'a pas pu être téléchargé"
  fi
done
grep -q "REVISION = '181'" "$THREE/three.core.js" && ok "three.js r181" || manque "three.js abîmé"
npx --yes $HF browser ensure >/dev/null 2>&1 && ok "Chrome de rendu" || manque "le Chrome de rendu n'a pas pu être installé"
echo "PRÊT"
