#!/bin/bash

count=0

while true; do
    clear

    printf "\033[38;5;51m======\033[38;5;201m TERMINAL\033[38;5;93m CLICKER \033[0m\n"
    echo "Punkte: $count"
    echo ""
    echo "[SPACE] = +1"
    echo "[b] = x2 Upgrade (Kosten: 20)"
    echo "[q] = Quit"

    read -n 1 key
    case $key in
        " ")
            ((count+=1))
            ;;
        b)
            if ((count >= 20)); then
                cost=20
                bonus=$((RANDOM % 4 + 2)) # random Upgrade
                count=$((count - cost + bonus))
            fi
            ;;
        q)
            exit 0
            ;;
    esac
done
