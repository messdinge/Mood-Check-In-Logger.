#!/usr/bin/env bash
LOG_FILE="mood-log.txt"

# Pastel 256-Color pallete
LAVENDAR='\033[38;5;183m'
GOLD='\033[38;5;222m'
PINK='\033[38;5;218m'
BLUE='\033[38;5;153m'
WHITE='\033[38;5;255m'
RESET='\033[0m'

clear
echo -e "${LAVENDAR}~*~*~*~*~*~*~*~*~*~*~*~*~*~*~*~*~*~${RESET}"
echo -e "  ${GOLD}*  ${PINK}Daily Mood & Study-In ${GOLD}*{RESET}"
echo -e "${LAVENDAR}~*~*~*~*~*~*~*~*~*~*~*~*~*~*~*~*~*~${RESET}"
echo ""
echo -e " ${PINK}(1)${WHITE} Add a new check-in ${GOLD}*${RESET}"
echo -e " ${BLUE}(2)${WHITE} View past check-in ${LAVENDAR}<3${RESET}"
echo -e " ${GOLD}(3)${WHITE} Exit ${RESET}"
echo ""
echo -ne "${LAVENDAR}> ${GOLD}Choose an option ${PINK}(1-3)${WHITE}: ${RESET}"
read -r choice

if [[ "$choice" == "1" ]]; then
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
echo ""
echo -e "${BLUE}~*~ ${GOLD}New Check-In ${Blue}~*~${RESET}"

echo -ne "  ${PINK}*{WHITE} What topic are you working on? ${LAVENDER}"
read -r topic

echo -ne "  ${GOLD}*${WHITE} Focus / energy level (1-5): ${LAVENDER}"
read -r rating

echo -ne "  ${BLUE}<3${WHITE} How is your mood right now? ${LAVENDER}"
read -r mood

echo -ne "  ${PINK}*${WHITE} One small win or note today: ${LAVENDER}"
read -r win

echo -e "${BLUE}~*~*~*~*~*~*~*~*~*~*~*~*~*~*~*~*~*~*~*~*~${RESET}"

{
    echo "* [$TIMESTAMP]"
    echo " - Topic: $topic"
    echo " - Focus Rating : $rating / 5 *"
    echo " - Mood: $mood"
    echo "---------------------------------------" 

} >> "$LOG_FILE"

echo -e "/n${GOLD}*** Saved to ${PINK}$LOG_FILE${GOLD}! Keep going!

elif [[ "$choice" == "2" ]]; then
    echo ""
    if[[ -f "$LOG_FILE" ]]; then
        echo -e "${LAVENDER}~*~ ${PINK}Your Past Check-Ins ${LAVENDER}~*~${RESET}"
        echo -e "${WHITE}"
        cat "$LOG_FILE
        echo -e "${LAVENDER}~*~*~*~*~*~*~*~*~*~**~*~*~*~*~*~*~*~**~*~*~${RESET}"
    else
        echo -e "${PINK}<3 No logs fount yet! Pick Option (1) first to add one. ${RESET}/n"
        fi

    else
        echo -e "/n${LAVENDER}See you next study session! ${GOLD}*${RESET}/n"
        fi 