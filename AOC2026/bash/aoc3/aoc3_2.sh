#!/bin/bash
# exit ved feil, utildelte variabler er feil, ikke globbing, exit ved feil i pipe kommandoer
set -eufo pipefail
# Gi fornuftig feilmelding
trap 'echo "Exit status $? på linje $LINENO fra: $BASH_COMMAND"' ERR
# Gå ut hvis man ikke kjører med bash (en luring har kjørt sh "skript")
if [[ "$(basename "${BASH}")" != "bash" ]]; then
  echo "$0 kan kun kjøres med bash"
  exit 1
fi
# Normalisere DEBUG
DEBUG="${DEBUG:=N}"
if [[ ${DEBUG:0:1} =~ [jJyY] ]]; then DEBUG="J"; else DEBUG="N"; fi

mapfile -t skog <"./aoc3.txt"
# mapfile -t skog <"./aoc3_liten.txt"

# firkantet skog
teller=0
maksy=${#skog[@]}
maksx=${#skog[0]}
for ((y = 0; y < maksy - 1; y++)); do
  for ((x = 0; x < maksx - 1; x++)); do
    if [[ ${skog[y]:x:1} == "#" ]]; then
      # Telle vannrette firkanter
      for ((a = 1; y + a < maksy && x + a < maksx; a++)); do
        if [[ ${skog[y + a]:x:1} == "#" &&
          ${skog[y]:x+a:1} == "#" &&
          ${skog[y + a]:x+a:1} == "#" ]]; then
          teller=$((teller + 1))
        fi
      done
      # Telle diagonale firkanter
      # nedover: søke fra og med linja under (y+1) til x pos linjer ned
      # echo "y:${y}, x:${x}"
      for ((yy = 1; y + yy <= maksy && x - yy >= 0; yy++)); do
        # bortover: x+1 til ?
        for ((xx = 1; x + xx < maksx && y + yy + xx < maksy; xx++)); do
          # echo "y:${y}, x:${x}, yy:${yy}, xx:${xx}, ${skog[y + yy]:x+xx:1}_${skog[y + yy + xx]:x+xx-yy:1}_${skog[y + xx]:x-yy:1}"
          if [[ ${skog[y + yy]:x+xx:1} == "#" &&
            ${skog[y + yy + xx]:x+xx-yy:1} == "#" &&
            ${skog[y + xx]:x-yy:1} == "#" ]]; then
            teller=$((teller + 1))
          fi
        done
      done
    fi
  done
done

echo "Firkanter: ${teller}"
