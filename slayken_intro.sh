#!/bin/bash

# ====== SLAYKEN TERMINAL INTRO ======

# Escape Code Shortcuts
ESC="\033"
RESET="${ESC}[0m"

# Gradient colors (blue → purple → pink)
gradient=(21 57 93 129 165 201 199 198)

# Slow typing function
typeText() {
    text="$1"
    delay="$2"
    for ((i=0; i<${#text}; i++)); do
        printf "${text:$i:1}"
        sleep "$delay"
    done
}

# Gradient printer
gradientText() {
    text="$1"
    length=${#text}

    for ((i=0; i<length; i++)); do
        c=${gradient[$((i % ${#gradient[@]}))]}
        printf "\033[38;5;${c}m${text:$i:1}"
    done
    printf "${RESET}\n"
}

# Pulsing logo animation
pulseLogo() {
    for i in {1..3}; do
        clear
        echo ""
        echo -e "        \033[38;5;57m███████\033[38;5;93m╗ ██\033[38;5;129m╗      \033[38;5;165m ██████\033[38;5;201m╗ ██\033[38;5;198m╗  ██\033[38;5;199m╗${RESET}"
        echo -e "        \033[38;5;57m██\033[38;5;93m╔════╝ ██\033[38;5;129m║     \033[38;5;165m ██\033[38;5;201m╔═══\033[38;5;198m██\033[38;5;199m╗██║ ██╔╝${RESET}"
        echo -e "        \033[38;5;57m███████\033[38;5;93m╗ ██\033[38;5;129m║     \033[38;5;165m ██\033[38;5;201m║   \033[38;5;198m██\033[38;5;199m║█████╔╝${RESET}"
        echo -e "        \033[38;5;57m╚════██\033[38;5;93m║ ██\033[38;5;129m║     \033[38;5;165m ██\033[38;5;201m║   \033[38;5;198m██\033[38;5;199m║██╔═██╗${RESET}"
        echo -e "        \033[38;5;57m███████\033[38;5;93m║ ███████\033[38;5;129m╗╚██████\033[38;5;165m╔╝\033[38;5;201m██\033[38;5;198m║  \033[38;5;199m██║██║  ██╗${RESET}"
        echo -e "        \033[38;5;57m╚══════╝ ╚══════╝ ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝${RESET}"
        echo ""
        sleep 0.25
    done
}

# Clear + Start
clear
echo ""
sleep 0.3

# Step 1: Small intro text
gradientText "» Initializing Slayken System…"
sleep 0.5
gradientText "» Loading Fighter Profiles…"
sleep 0.5
gradientText "» Booting Combat Engine…"
sleep 0.5
echo ""

# Step 2: Pulse logo
pulseLogo

sleep 0.4
clear

# Step 3: Fade-in hero title
gradientText "S L A Y K E N"
sleep 0.2
gradientText "F I G H T E R   O F   F I S T S"
sleep 0.5
echo ""

# Step 4: Typing effect tagline
printf "${ESC}[38;5;93m"
typeText "Enter the arena…" 0.06
printf "${RESET}\n\n"

sleep 0.7

# Step 5: Press Enter
echo -e "${ESC}[38;5;165mPress ENTER to begin…${RESET}"
read
clear
