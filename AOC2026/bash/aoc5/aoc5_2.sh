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

# [9] [bksp] [oct] [1->9] [4] [/3] [*7] [*9] [0->7]

# konvertere 12 desimal til oktal
# echo "obase=8; ibase=10; 12" | bc

mapfile -d ' ' -t knapper <"./aoc5.txt"

# printf "%s\n" "${knapper[@]}"

# gyldig startverdier er 0,4 og 8

# global variabel
skjerm=0

# trykker på knappen og skriver resultatet til stdout
trykknapp() {
  case "$1" in
    "[9]")
      if ((skjerm == 0)); then
        skjerm="9"
      else
        skjerm="${skjerm}9"
      fi
      ;;
    "[bksp]")
      if ((${#skjerm} == 1)); then
        skjerm=0
      else
        skjerm="${skjerm:0:${#skjerm}-1}"
      fi
      ;;
    "[oct]")
      skjerm="$(echo "obase=8; ibase=10; ${skjerm}" | bc)"
      ;;
    "[1->9]")
      skjerm="${skjerm//1/9}"
      ;;
    "[4]")
      if ((skjerm == 0)); then
        skjerm="4"
      else
        skjerm="${skjerm}4"
      fi
      ;;
    "[/3]")
      skjerm=$((skjerm / 3))
      ;;
    "[*7]")
      skjerm=$((skjerm * 7))
      ;;
    "[*9]")
      skjerm=$((skjerm * 9))
      ;;
    "[0->7]")
      skjerm="${skjerm//0/7}"
      ;;
    *)
      echo "ugyldig knapp"
      exit 1
      ;;
  esac
  echo "${skjerm}"
}

echo -n "Totalsum: "
{
  echo "0"
  for x in 0 4 8; do
    skjerm=0
    # echo -n "${knapper[x]}: "
    lagrex="${skjerm}"
    trykknapp "${knapper[x]}"
    for y in {0..8}; do
      # echo -n "${knapper[x]} ${knapper[y]}: "
      lagrey="${skjerm}"
      trykknapp "${knapper[y]}"
      for z in {0..8}; do
        # echo -n "${knapper[x]} ${knapper[y]} ${knapper[z]}: "
        lagrez="${skjerm}"
        trykknapp "${knapper[z]}"
        skjerm="${lagrez}"
      done
      skjerm="${lagrey}"
    done
    skjerm="${lagrex}"
  done
} | sort -u | awk '{s+=$1} END {print s}'
