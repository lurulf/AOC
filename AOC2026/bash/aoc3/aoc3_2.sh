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

# firkantet skog
teller=0
for ((y = 0; y < ${#skog[@]} - 1; y++)); do
  for ((x = 0; x < ${#skog[y]} - 1; x++)); do
    if [[ ${skog[y]:x:1} == "#" ]]; then
      for ((a = 1; y + a < ${#skog[@]} && x + a < ${#skog[y]}; a++)); do
        if [[ ${skog[y + a]:x:1} == "#" &&
          ${skog[y]:x+a:1} == "#" &&
          ${skog[y + a]:x+a:1} == "#" ]]; then
          teller=$((teller + 1))
        fi
      done
    fi
  done
done

echo "Firkanter: ${teller}"
