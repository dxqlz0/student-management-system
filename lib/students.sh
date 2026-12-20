#!/usr/bin/env bash

STUDENT_FILE="$PROJECT_ROOT/data/students.csv"

ensure_student_file() {
    if [[ ! -f "$STUDENT_FILE" ]]; then
        echo "id,name,email,department" > "$STUDENT_FILE"
    fi
}

id_exists() {
    grep -q "^$1," "$STUDENT_FILE" 2>/dev/null
}

add_student() {
    header
    echo -e "${BOLD}--- Add New Student ---${RESET}"
    local id name email dept
    read_required "Student ID (format: Letter + 6 digits, e.g. C210101): " id
    if ! valid_id "$id"; then
        echo -e "${RED}Invalid ID format. Example: C210101${RESET}"; press_enter; return 1
    fi
    if id_exists "$id"; then
        echo -e "${RED}Error: Student ID '$id' already exists.${RESET}"; press_enter; return 1
    fi
    read_required "Full Name: " name
    read_required "Email: " email
    if ! valid_email "$email"; then
        echo -e "${RED}Invalid email address.${RESET}"; press_enter; return 1
    fi
    read_required "Department: " dept
    echo "$id,$name,$email,$dept" >> "$STUDENT_FILE"
    echo -e "${GREEN}Student '$name' added successfully.${RESET}"
    press_enter
}

view_students() {
    header
    echo -e "${BOLD}--- All Students ---${RESET}"
    if [[ $(wc -l < "$STUDENT_FILE") -le 1 ]]; then
        echo -e "${YELLOW}No student records found.${RESET}"
    else
        printf "${BOLD}%-10s %-22s %-30s %-15s${RESET}\n" "ID" "NAME" "EMAIL" "DEPARTMENT"
        echo "--------------------------------------------------------------------------------"
        tail -n +2 "$STUDENT_FILE" | while IFS=',' read -r id name email dept; do
            printf "%-10s %-22s %-30s %-15s\n" "$id" "$name" "$email" "$dept"
        done
    fi
    press_enter
}

search_student() {
    header
    echo -e "${BOLD}--- Search Student ---${RESET}"
    local keyword
    read_required "Enter name or ID to search: " keyword
    local results
    results=$(grep -i "$keyword" "$STUDENT_FILE" | grep -v "^id,name")
    if [[ -z "$results" ]]; then
        echo -e "${YELLOW}No matching student found for '$keyword'.${RESET}"
    else
        echo -e "${GREEN}Match found:${RESET}"
        printf "${BOLD}%-10s %-22s %-30s %-15s${RESET}\n" "ID" "NAME" "EMAIL" "DEPARTMENT"
        echo "--------------------------------------------------------------------------------"
        echo "$results" | while IFS=',' read -r id name email dept; do
            printf "%-10s %-22s %-30s %-15s\n" "$id" "$name" "$email" "$dept"
        done
    fi
    press_enter
}

update_student() {
    header
    echo -e "${BOLD}--- Update Student ---${RESET}"
    local id name email dept
    read_required "Enter Student ID to update: " id
    if ! id_exists "$id"; then
        echo -e "${RED}No student found with ID '$id'.${RESET}"; press_enter; return 1
    fi
    # Show current record
    grep "^$id," "$STUDENT_FILE" | while IFS=',' read -r cid cname cemail cdept; do
        echo "Current: $cid | $cname | $cemail | $cdept"
    done
    read_required "New Full Name: " name
    read_required "New Email: " email
    if ! valid_email "$email"; then
        echo -e "${RED}Invalid email address.${RESET}"; press_enter; return 1
    fi
    read_required "New Department: " dept
    # Rewrite the file without the old record, then append the updated one
    grep -v "^$id," "$STUDENT_FILE" > "$STUDENT_FILE.tmp"
    echo "$id,$name,$email,$dept" >> "$STUDENT_FILE.tmp"
    mv "$STUDENT_FILE.tmp" "$STUDENT_FILE"
    echo -e "${GREEN}Student record updated successfully.${RESET}"
    press_enter
}

delete_student() {
    header
    echo -e "${BOLD}--- Delete Student ---${RESET}"
    local id confirm
    read_required "Enter Student ID to delete: " id
    if ! id_exists "$id"; then
        echo -e "${RED}No student found with ID '$id'.${RESET}"; press_enter; return 1
    fi
    read -rp "Are you sure you want to delete '$id'? (y/n): " confirm
    if [[ "$confirm" =~ ^[Yy]$ ]]; then
        grep -v "^$id," "$STUDENT_FILE" > "$STUDENT_FILE.tmp"
        mv "$STUDENT_FILE.tmp" "$STUDENT_FILE"
        # Also remove grades of the deleted student
        grep -v "^$id," "$GRADES_FILE" > "$GRADES_FILE.tmp" 2>/dev/null
        mv "$GRADES_FILE.tmp" "$GRADES_FILE" 2>/dev/null
        echo -e "${GREEN}Student '$id' deleted successfully.${RESET}"
    else
        echo -e "${YELLOW}Deletion cancelled.${RESET}"
    fi
    press_enter
}
