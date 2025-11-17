#!/bin/bash

text="Hello World"
colors=(196 202 208 214 220 190 154 118 82 46)

for ((i=0; i<${#text}; i++)); do
    c=${colors[$((i % ${#colors[@]}))]}
    printf "\033[38;5;${c}m${text:$i:1}"
done

printf "\033[0m\n"
