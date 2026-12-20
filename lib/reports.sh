#!/usr/bin/env bash

class_report() {
    header
    echo -e "${BOLD}--- Class Report ---${RESET}"
    if [[ $(wc -l < "$STUDENT_FILE") -le 1 ]]; then
        echo -e "${YELLOW}No student records found.${RESET}"; press_enter; return 1
    fi
    local total
    total=$(($(wc -l < "$STUDENT_FILE") - 1))
    echo "Total students : $total"
    echo ""
    echo "Department breakdown:"
    tail -n +2 "$STUDENT_FILE" | cut -d',' -f4 | sort | uniq -c | \
        awk '{printf "  %-4s %s\n", $1, $2}'
    echo ""
    if [[ $(wc -l < "$GRADES_FILE") -gt 1 ]]; then
        echo "Grade statistics:"
        tail -n +2 "$GRADES_FILE" | awk -F',' '
            {sum+=$3; n++; if(n==1||$3>max){max=$3; top=$1" "$2}; if(n==1||$3<min){min=$3}}
            END{
                printf "  Average score : %.2f\n", sum/n
                printf "  Highest score : %s (%s)\n", max, top
                printf "  Lowest score  : %s\n", min
            }'
    else
        echo "No grades recorded yet."
    fi
    press_enter
}

export_report() {
    header
    echo -e "${BOLD}--- Export Full Report ---${RESET}"
    local out="$PROJECT_ROOT/data/report_$(date +%Y%m%d_%H%M%S).txt"
    {
        echo "STUDENT MANAGEMENT SYSTEM - FULL REPORT"
        echo "Generated: $(date)"
        echo "================================================"
        echo ""
        echo "STUDENTS:"
        column -s, -t "$STUDENT_FILE"
        echo ""
        echo "GRADES:"
        column -s, -t "$GRADES_FILE"
        echo ""
        echo "SUMMARY:"
        echo "Total students: $(($(wc -l < "$STUDENT_FILE") - 1))"
    } > "$out" 2>/dev/null || cat "$out" 2>/dev/null
    echo -e "${GREEN}Report exported to: $out${RESET}"
    press_enter
}

backup_data() {
    header
    echo -e "${BOLD}--- Backup Data ---${RESET}"
    local dest="$PROJECT_ROOT/backups"
    mkdir -p "$dest"
    local archive="$dest/backup_$(date +%Y%m%d_%H%M%S).tar.gz"
    if tar -czf "$archive" -C "$PROJECT_ROOT/data" . 2>/dev/null; then
        echo -e "${GREEN}Backup created: $archive${RESET}"
    else
        echo -e "${RED}Backup failed.${RESET}"
    fi
    press_enter
}
