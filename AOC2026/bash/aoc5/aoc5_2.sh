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

# Må ha mere stack pga rekursjon
ulimit -s 32768

# [9] [bksp] [oct] [1->9] [4] [/3] [*7] [*9] [0->7]

# konvertere 12 desimal til oktal
# echo "obase=8; ibase=10; 12" | bc

mapfile -d ' ' -t knapper <"./aoc5.txt"

# global liste over tall man har fått
declare -a tall
# initiere alle til 0 = "ikke funnet"
for t in {1..9999}; do
  tall[t]=0
done
tall[0]=1

# printf "%s\n" "${knapper[@]}"

# gyldig startverdier er 0,4 og 8

# global variabel
skjerm=0

# trykker på knappen og skriver resultatet til stdout
trykknapp() {
  local nyskjerm
  case "$1" in
    "[9]")
      if ((skjerm == 0)); then
        nyskjerm="9"
      else
        nyskjerm="${skjerm}9"
      fi
      ;;
    "[bksp]")
      if ((${#skjerm} == 1)); then
        nyskjerm=0
      else
        nyskjerm="${skjerm:0:${#skjerm}-1}"
      fi
      ;;
    "[oct]")
      nyskjerm="$(echo "obase=8; ibase=10; ${skjerm}" | bc)"
      ;;
    "[1->9]")
      nyskjerm="${skjerm//1/9}"
      ;;
    "[4]")
      if ((skjerm == 0)); then
        nyskjerm="4"
      else
        nyskjerm="${skjerm}4"
      fi
      ;;
    "[/3]")
      nyskjerm=$((skjerm / 3))
      ;;
    "[*7]")
      nyskjerm=$((skjerm * 7))
      ;;
    "[*9]")
      nyskjerm=$((skjerm * 9))
      ;;
    "[0->7]")
      nyskjerm="${skjerm//0/7}"
      ;;
    *)
      echo "ugyldig knapp"
      exit 1
      ;;
  esac
  if ((nyskjerm < 10000)); then
    skjerm="${nyskjerm}"
  fi
}

rekursivtrykking() {
  # skjerm da vi begynte å trykke
  local startskjerm

  if ((tall[skjerm] == 0)); then
    startskjerm="${skjerm}"
    tall[skjerm]=1
    # echo "${skjerm}"
    # trykke alle knappene
    for k in {0..8}; do
      trykknapp "${knapper[k]}"
      if ((tall[skjerm] == 0)); then
        rekursivtrykking
      fi
      skjerm="${startskjerm}"
    done
  fi
}

for x in 0 4 8; do
  skjerm=0
  trykknapp "${knapper[x]}"
  rekursivtrykking
done

echo -n "Totalsum: "
{
  for t in {0..9999}; do
    if ((tall[t] == 1)); then
      echo "${t}"
    fi
  done
} | awk '{s+=$1} END {print s}'
