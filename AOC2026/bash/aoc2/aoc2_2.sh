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

program="$(cat ./aoc2.txt)"

tt=1
declare -A pteller
declare -A sekvensnr
for t in r o y g b v; do
  pteller["${t}"]=0
  sekvensnr["${t}"]="${tt}"
  tt="$((tt + 1))"
done

# Telle antall av hver bokstav
for ((t = 0; t < ${#program}; t++)); do
  k="${program:t:1}"
  pteller["${k}"]="$((pteller["${k}"] + 1))"
done

# beregne reiselengde
forrige="r"
reiselengde=$((pteller["r"] * 6))
for t in v b g y o; do
  # echo "r:${reiselengde}, ${t}: ${pteller["${t}"]}"
  if ((pteller["${t}"] > 0)); then
    if ((sekvensnr["${forrige}"] < sekvensnr["${t}"])); then
      avstand=$((sekvensnr["${t}"] - sekvensnr["${forrige}"]))
    else
      avstand=$((sekvensnr["${t}"] + 6 - sekvensnr["${forrige}"]))
    fi
    reiselengde=$((reiselengde + (pteller["${t}"] - 1) * 6 + avstand))
    # echo "a:${avstand}"
    forrige="${t}"
  fi
done

echo "Reiselengde: ${reiselengde}"
