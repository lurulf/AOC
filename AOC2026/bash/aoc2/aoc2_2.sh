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

# Må lage noe som sorterer programmet
program="$(cat ./aoc2.txt)"
# r,v,g,y,o





reiselengde=0
segmentreiselengde=1

sekvens="roygbv"
declare -A sekvensnr
sekvensnr["r"]=1
sekvensnr["o"]=2
sekvensnr["y"]=3
sekvensnr["g"]=4
sekvensnr["b"]=5
sekvensnr["v"]=6

for ((t = 0; t < ${#program}; t++)); do
  k="${program:t:1}"
  st="${sekvensnr["${k}"]}"
  if ((segmentreiselengde < st)); then
    reiselengde=$((reiselengde + st - segmentreiselengde))
  else
    reiselengde=$((reiselengde + st + 6 - segmentreiselengde))
  fi
  segmentreiselengde="${st}"
  # echo "k:${k}, st:${st},rl:${reiselengde}, srl:${segmentreiselengde}"
done

echo "Reiselengde: ${reiselengde}"
