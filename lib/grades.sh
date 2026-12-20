#!/usr/bin/env bash

GRADES_FILE="$PROJECT_ROOT/data/grades.csv"

ensure_grades_file() {
    if [[ ! -f "$GRADES_FILE" ]]; then
        echo "id,course,score" > "$GRADES_FILE"
    fi
}

add_grade() {
    header
    echo -e "${BOLD}--- Record a Grade ---${RESET}"
    local id course score
    read_required "Student ID: " id
    if ! id_exists "$id"; then
        echo -e "${RED}Error: Student ID '$id' does not exist. Add the student first.${RESET}"
        press_enter; return 1
    fi
    read_required "Course Code (e.g. CSE210): " course
    read_required "Score (0-100): " score
    if ! valid_score "$score"; then
        echo -e "${RED}Invalid score. Must be a number between 0 and 100.${RESET}"
        press_enter; return 1
    fi
    echo "$id,$course,$score" >> "$GRADES_FILE"
    echo -e "${GREEN}Grade recorded: $id $course = $score${RESET}"
    press_enter
}

view_grades() {
    header
    echo -e "${BOLD}--- View Grades ---${RESET}"
    local id
    read_required "Enter Student ID: " id
    if ! id_exists "$id"; then
        echo -e "${RED}No student found with ID '$id'.${RESET}"; press_enter; return 1
    fi
    local records
    records=$(grep "^$id," "$GRADES_FILE" 2>/dev/null)
    if [[ -z "$records" ]]; then
        echo -e "${YELLOW}No grades recorded for '$id'.${RESET}"
    else
        echo -e "Grades for ${BOLD}$id${RESET}:"
        echo "$records" | while IFS=',' read -r gid course score; do
            printf "  %-12s %s\n" "$course" "$score"
        done
        local avg
        avg=$(echo "$records" | awk -F',' '{sum+=$3; n++} END{if(n>0) printf "%.2f", sum/n}')
        echo -e "${CYAN}Average score: $avg${RESET}"
    fi
    press_enter
}
