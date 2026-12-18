#!/bin/bash
# shellcheck disable=SC2312
set -eufo pipefail

inndatafil="./input_aoc7.txt"

declare -a straaler
declare -a forrigestraaler
declare -a tomstraaler
linje="$(head -1 "${inndatafil}")"
for ((t = 0; t < ${#linje}; t++)); do
  if [[ ${linje:t:1} == "S" ]]; then
    startx="${t}"
  fi
  tomstraaler[t]=0
done

straaler=("${tomstraaler[@]}")
straaler[startx]=1
sluttx="${startx}"

while IFS= read -r linje; do
  forrigestraaler=("${straaler[@]}")
  straaler=("${tomstraaler[@]}")
  for ((t = startx; t <= sluttx; t++)); do
    case "${linje:t:1}" in
      ".")
        straaler[t]="$((straaler[t] + forrigestraaler[t]))"
        ;;
      "^")
        straaler[t - 1]=$((straaler[t - 1] + forrigestraaler[t]))
        straaler[t + 1]=$((straaler[t + 1] + forrigestraaler[t]))
        ;;
      *) ;;
    esac
  done
  if [[ ${linje:startx:1} == "^" ]]; then
    startx=$((startx - 1))
  fi
  if [[ ${linje:sluttx:1} == "^" ]]; then
    sluttx=$((sluttx + 1))
  fi
done < <(grep '\^' "${inndatafil}")

sum=0
for ((t = 0; t < ${#straaler[@]}; t++)); do
  sum=$((sum + straaler[t]))
done

echo "${sum}"
