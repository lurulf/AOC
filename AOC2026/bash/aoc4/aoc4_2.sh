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
strekkode="$(tr -d '[:space:]' <"./aoc4.txt")"
strekkodelengde=${#strekkode}

# Har vi funnet en bit som fungerer
funnetbit=0
bit=""
for ((bitlengde = 1; bitlengde <= strekkodelengde && funnetbit == 0; bitlengde++)); do
  # bitok=0 hvis bit ikke OK
  bitok=1
  # sjekke biter
  bit="${strekkode:0:bitlengde}"
  for ((sjekkstart = bitlengde; sjekkstart <= strekkodelengde && bitok == 1; sjekkstart += bitlengde)); do
    for ((bittest = 0; bittest < bitlengde && sjekkstart + bittest < strekkodelengde && bitok == 1; bittest++)); do
      # strekkodetegn som sammenlignes
      s="${strekkode:sjekkstart+bittest:1}"
      # bit tegn som sammenlignes
      b="${bit:bittest:1}"
      # hvis s==? || s==b fortsett
      if [[ ${s} != "?" && ${s} != "${b}" ]]; then
        if [[ ${b} == "?" ]]; then
          # sett bit til tegnet s
          if ((bittest == 0)); then
            # starten
            bit="${s}${bit:1:bitlengde-1}"
          elif ((bittest < bitlengde)); then
            # midten
            bit="${bit:0:bittest}${s}${bit:bittest+1:bitlengde-bittest-1}"
          else
            # slutten
            bit="${bit:0:bittest-1}${s}"
          fi
        else
          bitok=0
        fi
      fi
    done
  done
  if ((bitok == 1)); then
    totalsum=$((totalsum + bitlengde))
    # echo "bit: ${bit}, bitlengde:${bitlengde}"
    # echo "Ny totalsum:${totalsum}"
    funnetbit=1
  fi
done

echo "Totalsum: ${totalsum}"
