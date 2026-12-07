#!/usr/bin/env bash
# Une clips/take1..4.mp4 en un MP4 vertical 1080x1920 de 30 s, con música opcional.
# Uso: ./montar.sh [musica.mp3]   (también detecta clips/musica.mp3)
set -euo pipefail
cd "$(dirname "$0")"
OUT="${OUT:-papa_noel_lorenzo.mp4}"
MUSIC="${1:-clips/musica.mp3}"
DUR=30

inputs=(); filt=""; n=0
for f in clips/take*.mp4; do
  [ -e "$f" ] || { echo "No hay clips en clips/take*.mp4" >&2; exit 1; }
  inputs+=(-i "$f")
  filt+="[$n:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,fps=30,format=yuv420p[v$n];"
  filt+="[$n:a]aresample=48000,aformat=channel_layouts=stereo[a$n];"
  n=$((n+1))
done
for i in $(seq 0 $((n-1))); do filt+="[v$i][a$i]"; done
filt+="concat=n=$n:v=1:a=1[v][voz]"

if [ -f "$MUSIC" ]; then
  inputs+=(-stream_loop -1 -i "$MUSIC")
  # Música a bajo volumen y con ducking cuando habla Papá Noel
  filt+=";[$n:a]aresample=48000,aformat=channel_layouts=stereo,volume=0.35[m];"
  filt+="[voz]asplit[v1][v2];[m][v1]sidechaincompress=threshold=0.03:ratio=8:attack=20:release=400[md];"
  filt+="[v2][md]amix=inputs=2:duration=first:normalize=0,alimiter=limit=0.95[a]"
else
  echo "Aviso: sin música (pasa un mp3 como argumento)." >&2
  filt+=";[voz]anull[a]"
fi

ffmpeg -y "${inputs[@]}" -filter_complex "$filt" -map "[v]" -map "[a]" \
  -t "$DUR" -c:v libx264 -preset slow -crf 17 -profile:v high -pix_fmt yuv420p \
  -c:a aac -b:a 192k -movflags +faststart "$OUT"
echo "Listo: $OUT"
