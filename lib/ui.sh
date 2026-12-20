#!/usr/bin/env bash

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
RESET='\033[0m'

header() {
    clear
    echo -e "${CYAN}${BOLD}==========================================="
    echo -e "     STUDENT MANAGEMENT SYSTEM (Bash)"
    echo -e "===========================================${RESET}"
}

press_enter() {
    echo ""
    read -rp "Press Enter to continue..."
}

read_required() {
    local prompt="$1" var_name="$2" value
    while true; do
        read -rp "$prompt" value
        if [[ -n "${value// /}" ]]; then
            printf -v "$var_name" '%s' "$value"
            return 0
        fi
        echo -e "${RED}Error: this field cannot be empty.${RESET}"
    done
}

valid_id() {
    [[ "$1" =~ ^[A-Z][0-9]{6}$ ]]
}


valid_email() {
    [[ "$1" =~ ^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$ ]]
}

# Validate numeric score 0-100
valid_score() {
    [[ "$1" =~ ^[0-9]+(\.[0-9]+)?$ ]] && awk -v s="$1" 'BEGIN{exit !(s>=0 && s<=100)}'
}
