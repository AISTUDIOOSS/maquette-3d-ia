#!/bin/bash
# Installe les skills « Maquette 3D IA » pour Claude Code, avec tout ce qu'il faut pour les faire marcher :
# node, ffmpeg, three.js et le Chrome de rendu. Sans Homebrew ni mot de passe. Relançable sans risque.
# Mac (Apple Silicon ou Intel), Windows 10/11 (Git Bash, le terminal de Claude Code) ou Linux.
# usage : bash install.sh
set -euo pipefail
SRC=$(cd "$(dirname "$0")" && pwd)
SKILLS="$HOME/.claude/skills"; BIN="$HOME/.local/bin"; OUTILS="$HOME/.maquette-3d-ia-outils"
ok() { printf '  ✓ %s\n' "$1"; }
stop() { printf '\n✗ %s\n' "$1"; exit "${2:-1}"; }
sha() { if command -v sha256sum >/dev/null; then sha256sum "$1"; else shasum -a 256 "$1"; fi | cut -d' ' -f1; }
dezip() { if command -v unzip >/dev/null; then unzip -o -q "$1" -d "$2"; else
  powershell.exe -NoProfile -Command "Expand-Archive -Force -LiteralPath '$(cygpath -w "$1")' -DestinationPath '$(cygpath -w "$2")'"; fi; }
lanceur() { printf '#!/bin/sh\nexec "%s" "$@"\n' "$2" > "$BIN/$1"; chmod +x "$BIN/$1"; }

echo "1/5 Machine"
case "$(uname -s)" in
  Darwin) OS=mac; [ "$(uname -m)" = arm64 ] && ARCH=arm64 || ARCH=x64; ok "Mac ($ARCH)" ;;
  MINGW*|MSYS*|CYGWIN*) OS=win; ARCH=x64; ok "Windows" ;;
  Linux) OS=linux; [ "$(uname -m)" = aarch64 ] && ARCH=arm64 || ARCH=x64; ok "Linux ($ARCH)" ;;
  *) stop "Système non pris en charge : il faut un Mac, Windows 10/11 ou Linux." ;;
esac

echo "2/5 Outils (node, ffmpeg)"
mkdir -p "$BIN" "$OUTILS"; export PATH="$BIN:$PATH"
case $OS in mac) PROFILS=("$HOME/.zprofile" "$HOME/.zshrc") ;; *) PROFILS=("$HOME/.bashrc"); [ -f "$HOME/.bash_profile" ] && PROFILS+=("$HOME/.bash_profile") ;; esac
for f in "${PROFILS[@]}"; do
  grep -q 'maquette-3d-ia' "$f" 2>/dev/null || printf '\nexport PATH="$HOME/.local/bin:$PATH"  # maquette-3d-ia\n' >> "$f"
done
TMPD=$(mktemp -d); trap 'rm -rf "$TMPD" 2>/dev/null || true' EXIT
if command -v node >/dev/null && command -v npx >/dev/null; then ok "node déjà là ($(node -v))"
else
  case $OS in mac) PAQ="darwin-$ARCH.tar.gz" ;; linux) PAQ="linux-$ARCH.tar.gz" ;; win) PAQ="win-x64.zip" ;; esac
  NODE=$(curl -fsSL https://nodejs.org/dist/latest-v22.x/SHASUMS256.txt | grep "$PAQ" | head -1)
  curl -fsSL -o "$TMPD/node.paq" "https://nodejs.org/dist/latest-v22.x/${NODE##* }"
  [ "$(sha "$TMPD/node.paq")" = "${NODE%% *}" ] || stop "Téléchargement de node abîmé, relance l'installation."
  rm -rf "$OUTILS/node"
  if [ $OS = win ]; then
    dezip "$TMPD/node.paq" "$TMPD/node"; mv "$TMPD"/node/node-* "$OUTILS/node"
    lanceur node "$OUTILS/node/node.exe"; lanceur npm "$OUTILS/node/npm"; lanceur npx "$OUTILS/node/npx"
  else
    mkdir -p "$OUTILS/node"; tar -xzf "$TMPD/node.paq" -C "$OUTILS/node" --strip-components 1
    for t in node npm npx; do ln -sf "$OUTILS/node/bin/$t" "$BIN/$t"; done
  fi
  ok "node installé ($(node -v))"
fi
if command -v ffmpeg >/dev/null && command -v ffprobe >/dev/null; then ok "ffmpeg déjà là"
else
  case $OS in
    mac) [ $ARCH = arm64 ] && A=arm64 || A=amd64
         for t in ffmpeg ffprobe; do
           curl -fsSL -o "$TMPD/$t.zip" "https://ffmpeg.martin-riedl.de/redirect/latest/macos/$A/release/$t.zip"
           unzip -o -q "$TMPD/$t.zip" -d "$BIN"; chmod +x "$BIN/$t"
         done ;;
    win) curl -fsSL -o "$TMPD/ffmpeg.zip" "https://github.com/BtbN/FFmpeg-Builds/releases/download/latest/ffmpeg-master-latest-win64-gpl.zip"
         dezip "$TMPD/ffmpeg.zip" "$TMPD/ffmpeg"; cp "$TMPD"/ffmpeg/*/bin/ffmpeg.exe "$TMPD"/ffmpeg/*/bin/ffprobe.exe "$BIN/" ;;
    linux) [ $ARCH = arm64 ] && A=linuxarm64 || A=linux64
         curl -fsSL -o "$TMPD/ffmpeg.tar.xz" "https://github.com/BtbN/FFmpeg-Builds/releases/download/latest/ffmpeg-master-latest-$A-gpl.tar.xz"
         mkdir -p "$TMPD/ffmpeg"; tar -xJf "$TMPD/ffmpeg.tar.xz" -C "$TMPD/ffmpeg"; cp "$TMPD"/ffmpeg/*/bin/ffmpeg "$TMPD"/ffmpeg/*/bin/ffprobe "$BIN/" ;;
  esac
  ok "ffmpeg installé"
fi

echo "3/5 Skills dans $SKILLS"
mkdir -p "$SKILLS"; SAUVE="$HOME/.maquette-3d-ia-sauvegarde/$(date +%Y%m%d-%H%M%S)"
for d in "$SRC"/skills/*/; do
  n=$(basename "$d"); cible="$SKILLS/$n"
  if [ -e "$cible" ] && ! diff -rq "$d" "$cible" >/dev/null 2>&1; then
    mkdir -p "$SAUVE"; mv "$cible" "$SAUVE/$n"; echo "  ancienne version de $n mise de côté dans $SAUVE"
  fi
  mkdir -p "$cible"; cp -R "$d". "$cible/"; ok "$n"
done
chmod +x "$SKILLS"/maquette-3d/scripts/*.sh

echo "4/5 three.js et rendu (premier lancement : quelques minutes)"
bash "$SKILLS/maquette-3d/scripts/verifier.sh" | sed 's/^/  /' | grep -v PRÊT || stop "Vérification ratée, relance l'installation."

echo "5/5 Test : la scène modèle se lit"
TEST="$TMPD/scene test"; cp -R "$SKILLS/maquette-3d/assets/scene-modele" "$TEST"
(cd "$TEST" && npx --yes hyperframes@0.8.114 check >/dev/null 2>&1) && ok "scène modèle valide" || stop "La scène modèle ne passe pas la vérification, relance l'installation."
for n in "$SRC"/skills/*/; do [ -f "$SKILLS/$(basename "$n")/SKILL.md" ] || stop "skill $(basename "$n") manquant"; done
echo
echo "INSTALLATION OK — skills : $(cd "$SRC/skills" && ls | tr '\n' ' ')"
echo "Ferme puis rouvre Claude Code, puis demande : « fais-moi une maquette 3D de … »"
