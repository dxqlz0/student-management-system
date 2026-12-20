#!/usr/bin/env bash

set -u

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export PROJECT_ROOT

source "$PROJECT_ROOT/lib/ui.sh"
source "$PROJECT_ROOT/lib/students.sh"
source "$PROJECT_ROOT/lib/grades.sh"
source "$PROJECT_ROOT/lib/reports.sh"

ensure_student_file
ensure_grades_file

show_menu() {
    echo ""
    echo -e "${BOLD}MAIN MENU${RESET}"
    echo "  1) Add Student"
    echo "  2) View All Students"
    echo "  3) Search Student"
    echo "  4) Update Student"
    echo "  5) Delete Student"
    echo "  6) Record Grade"
    echo "  7) View Grades"
    echo "  8) Class Report"
    echo "  9) Export Report to File"
    echo " 10) Backup Data"
    echo "  0) Exit"
}

main_loop() {
    local choice
    while true; do
        header
        show_menu
        read -rp "Enter your choice [0-10]: " choice
        case "$choice" in
            1) add_student ;;
            2) view_students ;;
            3) search_student ;;
            4) update_student ;;
            5) delete_student ;;
            6) add_grade ;;
            7) view_grades ;;
            8) class_report ;;
            9) export_report ;;
            10) backup_data ;;
            0) echo -e "${GREEN}Goodbye!${RESET}"; exit 0 ;;
            *) echo -e "${RED}Invalid choice. Please enter 0-10.${RESET}"; press_enter ;;
        esac
    done
}

main_loop
