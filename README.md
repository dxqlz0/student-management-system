# Student Management System (Bash)

A menu-driven command-line application for managing student records and grades,
developed as a project for **CSE 210: Operating Systems Lab**.

## Features

- **Add Student** — register a student with validated ID, name, email, and department
- **View All Students** — tabulated list of every record
- **Search Student** — find records by name or ID (case-insensitive)
- **Update Student** — modify an existing record
- **Delete Student** — remove a record (with confirmation, also removes grades)
- **Record Grade** — store a course score (0–100) for any registered student
- **View Grades** — per-student grade list with computed average
- **Class Report** — totals, department breakdown, and grade statistics
  (average, highest, lowest)
- **Export Report** — writes a full timestamped report to a text file
- **Backup Data** — creates a compressed `.tar.gz` archive of all data

## Data Storage

Records are stored in plain CSV files (no database required):

| File | Format |
|------|--------|
| `data/students.csv` | `id,name,email,department` |
| `data/grades.csv` | `id,course,score` |

## Directory Structure

```
student-management-system/
├── main.sh            # entry point and main menu loop
├── lib/
│   ├── ui.sh          # colors, menus, input validation helpers
│   ├── students.sh    # student CRUD operations
│   ├── grades.sh      # grade recording and viewing
│   └── reports.sh     # report generation and backup
├── data/              # CSV data files (created automatically)
├── samples/           # sample data for testing
└── README.md
```

## Setup and Running

```bash
git clone https://github.com/sammo393/student-management-system
cd student-management-system
chmod +x main.sh lib/*.sh
./main.sh
```

Requires any standard Linux environment with Bash 4+ and common utilities
(`awk`, `grep`, `tar`, `column`).

## Bash Concepts Used

- Variables and environment export (`PROJECT_ROOT`)
- Functions and modular source files
- `if`/`case` conditionals and `while` loops
- Regular expressions for input validation (ID, email, score)
- Text processing with `awk`, `grep`, `cut`, `sort`, `uniq`, `column`
- File redirection, temporary files, and CSV handling
- Error handling and user confirmation prompts

## Sample Data

A sample CSV is provided in `samples/sample_students.csv`. To load it:

```bash
cp samples/sample_students.csv data/students.csv
```
