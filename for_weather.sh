#!/bin/bash

if [[ ! -f "cities.txt" ]]; then
  echo "cities.txt not found. Create it with one city name per line."
  exit 1
fi

while IFS= read -r x || [[ -n "$x" ]]; do
  [[ -z "$x" ]] && continue
  weather=$(curl -s "http://wttr.in/${x}?format=3")
  echo "The weather for $weather"
done < "cities.txt"
