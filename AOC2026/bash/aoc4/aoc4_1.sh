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

totalsum=0
while read -r strekkode; do
  for ((l = 1; l < ${#strekkode}; l++)); do
    # sjekke biter
    bit="${strekkode:0:l}"
    # Sjekk hver bit av strekkode mot bit
    # Hvis det ikke passer, øk lengde på bit og gjenta
    # Hvis en seksjon ikke passer, men det som ikke passer i biten er "?", sett "?" i biten til ny verdi og fortsett testing ut linja
    # Klipp at hvis vi har for lang bit på siste test
  done
done <"./aoc4_liten.txt"
