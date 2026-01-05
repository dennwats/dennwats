#!/bin/bash

# RHCSA Module 1: Essential Tools & Commands

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../../.." && pwd)"
LIB_DIR="$ROOT_DIR/lib"

source "$LIB_DIR/utils.sh"
source "$LIB_DIR/grader.sh"
source "$LIB_DIR/progress.sh"

CURRENT_TRACK="rhcsa"
CURRENT_MODULE="01-essential-tools"

# Mark module as started
mark_module_started "$CURRENT_TRACK" "$CURRENT_MODULE"

# Main module function
main() {
    clear
    print_header "RHCSA: Essential Tools & Commands" "$BLUE"

    echo -e "${BOLD}Learning Objectives:${NC}"
    echo ""
    print_objective "1" "Access a shell prompt and issue commands with correct syntax"
    print_objective "2" "Use input-output redirection (>, >>, |, 2>, etc.)"
    print_objective "3" "Use grep and regular expressions to analyze text"
    print_objective "4" "Access remote systems using SSH"
    print_objective "5" "Archive, compress, and decompress files"
    print_objective "6" "Create and edit text files"
    print_objective "7" "Find and process files using find and xargs"
    echo ""

    wait_for_user

    # Show menu
    while true; do
        clear
        print_header "Essential Tools & Commands" "$BLUE"
        echo -e "${GREEN}Choose an option:${NC}"
        echo ""
        echo "  1) Learn: Command Line Basics"
        echo "  2) Learn: Input/Output Redirection"
        echo "  3) Learn: Text Processing with grep"
        echo "  4) Learn: File Archiving & Compression"
        echo "  5) Learn: Find and Process Files"
        echo ""
        echo "  6) Practice: Hands-on Exercises"
        echo "  7) Test: Graded Assessment"
        echo ""
        echo "  b) Back to Main Menu"
        echo ""
        echo -n "Enter your choice: "
        read -r choice

        case $choice in
            1) learn_command_basics ;;
            2) learn_redirection ;;
            3) learn_grep ;;
            4) learn_archiving ;;
            5) learn_find ;;
            6) practice_exercises ;;
            7) graded_assessment ;;
            b|B) return 0 ;;
            *) print_error "Invalid choice"; sleep 1 ;;
        esac
    done
}

# Learn: Command Line Basics
learn_command_basics() {
    clear
    print_header "Command Line Basics" "$CYAN"

    echo -e "${BOLD}Essential Commands:${NC}"
    echo ""

    show_example "List files" "ls -lah"
    echo "  -l: long format  -a: show hidden  -h: human-readable sizes"
    echo ""

    show_example "Print working directory" "pwd"
    echo ""

    show_example "Change directory" "cd /var/log"
    echo ""

    show_example "View file contents" "cat /etc/os-release"
    echo ""

    show_example "View file page by page" "less /var/log/messages"
    echo "  Space: next page  b: previous page  q: quit  /: search"
    echo ""

    show_example "View first 10 lines" "head -n 10 /etc/passwd"
    echo ""

    show_example "View last 10 lines" "tail -n 10 /var/log/messages"
    echo ""

    show_example "Follow log file in real-time" "tail -f /var/log/messages"
    echo ""

    show_example "Create directory" "mkdir -p /tmp/mydir/subdir"
    echo "  -p: create parent directories as needed"
    echo ""

    show_example "Copy files" "cp -r /source /destination"
    echo "  -r: recursive (for directories)  -i: interactive  -v: verbose"
    echo ""

    show_example "Move/rename files" "mv oldname newname"
    echo ""

    show_example "Remove files" "rm -rf /tmp/mydir"
    echo "  -r: recursive  -f: force (no prompt)  WARNING: Be careful!"
    echo ""

    wait_for_user
}

# Learn: Input/Output Redirection
learn_redirection() {
    clear
    print_header "Input/Output Redirection" "$CYAN"

    echo -e "${BOLD}Redirection Operators:${NC}"
    echo ""

    show_code "# Standard Output Redirection
command > file        # Overwrite file with output
command >> file       # Append output to file
command 2> file       # Redirect errors to file
command &> file       # Redirect both output and errors

# Standard Input Redirection
command < file        # Read input from file

# Pipes
command1 | command2   # Pass output of cmd1 to cmd2

# Here Documents
cat << EOF > file
Line 1
Line 2
EOF"

    echo ""
    echo -e "${BOLD}Practical Examples:${NC}"
    echo ""

    show_example "Save command output" "ls -l > file_list.txt"
    show_example "Append to file" "date >> logfile.txt"
    show_example "Redirect errors" "find / -name myfile 2> /dev/null"
    show_example "Combine outputs" "command &> output.log"
    show_example "Pipe commands" "cat /etc/passwd | grep root | wc -l"
    show_example "Multiple pipes" "ps aux | grep httpd | awk '{print \$2}'"

    echo ""
    wait_for_user
}

# Learn: Text Processing with grep
learn_grep() {
    clear
    print_header "Text Processing with grep" "$CYAN"

    echo -e "${BOLD}grep Basics:${NC}"
    echo ""

    show_code "# Basic syntax
grep 'pattern' file

# Common options
-i    # Case insensitive
-v    # Invert match (show non-matching lines)
-r    # Recursive search
-n    # Show line numbers
-c    # Count matching lines
-l    # Show only filenames
-E    # Extended regex
-A 3  # Show 3 lines after match
-B 3  # Show 3 lines before match
-C 3  # Show 3 lines around match"

    echo ""
    echo -e "${BOLD}Regular Expression Examples:${NC}"
    echo ""

    show_example "Basic search" "grep 'error' /var/log/messages"
    show_example "Case insensitive" "grep -i 'error' /var/log/messages"
    show_example "Line numbers" "grep -n 'root' /etc/passwd"
    show_example "Recursive search" "grep -r 'TODO' /home/user/projects/"
    show_example "Multiple patterns" "grep -E 'error|warning|critical' logfile"
    show_example "Beginning of line" "grep '^root' /etc/passwd"
    show_example "End of line" "grep 'bash$' /etc/passwd"
    show_example "Word boundary" "grep '\broot\b' /etc/passwd"
    show_example "With context" "grep -C 2 'error' /var/log/messages"

    echo ""
    wait_for_user
}

# Learn: File Archiving & Compression
learn_archiving() {
    clear
    print_header "File Archiving & Compression" "$CYAN"

    echo -e "${BOLD}tar Command:${NC}"
    echo ""

    show_code "# Create archive
tar -cvf archive.tar /path/to/files
  c: create  v: verbose  f: file

# Create compressed archives
tar -czf archive.tar.gz /path     # gzip compression
tar -cjf archive.tar.bz2 /path    # bzip2 compression
tar -cJf archive.tar.xz /path     # xz compression

# Extract archives
tar -xvf archive.tar              # extract
tar -xzf archive.tar.gz           # extract gzip
tar -xjf archive.tar.bz2          # extract bzip2

# List archive contents
tar -tvf archive.tar              # list files

# Extract to specific directory
tar -xzf archive.tar.gz -C /destination/"

    echo ""
    echo -e "${BOLD}Compression Tools:${NC}"
    echo ""

    show_example "Compress with gzip" "gzip largefile.txt        # creates largefile.txt.gz"
    show_example "Decompress gzip" "gunzip largefile.txt.gz"
    show_example "Compress with bzip2" "bzip2 largefile.txt       # creates largefile.txt.bz2"
    show_example "Decompress bzip2" "bunzip2 largefile.txt.bz2"
    show_example "Compress with xz" "xz largefile.txt          # creates largefile.txt.xz"
    show_example "Decompress xz" "unxz largefile.txt.xz"

    echo ""
    wait_for_user
}

# Learn: Find and Process Files
learn_find() {
    clear
    print_header "Find and Process Files" "$CYAN"

    echo -e "${BOLD}find Command:${NC}"
    echo ""

    show_code "# Basic syntax
find /path -name 'pattern'

# Common options
-name      # Search by name
-iname     # Case insensitive name
-type f    # Files only
-type d    # Directories only
-size +10M # Files larger than 10MB
-mtime -7  # Modified in last 7 days
-user root # Owned by root
-perm 644  # Specific permissions

# Execute commands on results
-exec command {} \\;
-delete    # Delete found files"

    echo ""
    echo -e "${BOLD}Practical Examples:${NC}"
    echo ""

    show_example "Find by name" "find /etc -name '*.conf'"
    show_example "Find directories" "find /var -type d -name log"
    show_example "Find large files" "find /home -type f -size +100M"
    show_example "Find recent files" "find /tmp -mtime -1"
    show_example "Find and list" "find /etc -name '*.conf' -exec ls -lh {} \\;"
    show_example "Find and delete" "find /tmp -name '*.tmp' -delete"
    show_example "Find empty files" "find /var/log -type f -empty"

    echo ""
    echo -e "${BOLD}Using xargs:${NC}"
    echo ""

    show_example "Process with xargs" "find /etc -name '*.conf' | xargs grep 'server'"
    show_example "Safe xargs" "find /path -name '*.txt' -print0 | xargs -0 rm"

    echo ""
    wait_for_user
}

# Practice Exercises
practice_exercises() {
    clear
    print_header "Practice Exercises" "$YELLOW"

    echo -e "${BOLD}Complete the following tasks in /tmp/rhcsa-practice:${NC}"
    echo ""

    local practice_dir="/tmp/rhcsa-practice"
    rm -rf "$practice_dir"
    mkdir -p "$practice_dir"
    cd "$practice_dir"

    echo "1. Create a directory structure: projects/web/{css,js,images}"
    echo "2. Create files: index.html, style.css, script.js in appropriate directories"
    echo "3. Use grep to find all occurrences of 'error' in /var/log (if accessible)"
    echo "4. Create a tar.gz archive of the projects directory"
    echo "5. Find all .conf files in /etc (if accessible)"
    echo ""
    echo -e "${GREEN}Work directory: $practice_dir${NC}"
    echo ""

    wait_for_user "Press Enter when you've completed the exercises..."

    echo ""
    print_info "Great practice! Check your work manually or proceed to the graded assessment."
    echo ""

    wait_for_user
}

# Graded Assessment
graded_assessment() {
    clear
    print_header "Graded Assessment" "$MAGENTA"

    init_grading
    start_exercise "Essential Tools Assessment"

    echo -e "${BOLD}You have 15 minutes to complete this assessment.${NC}"
    echo ""
    echo "Tasks to complete in /tmp/rhcsa-test:"
    echo ""
    echo "1. Create directory structure: data/{backup,logs,config}"
    echo "2. Create file: data/config/app.conf with content 'port=8080'"
    echo "3. Create archive: data-backup.tar.gz of the data directory"
    echo "4. Create file: data/logs/app.log with 10 lines of sample log entries"
    echo "5. Set permissions 640 on app.conf"
    echo ""

    wait_for_user "Press Enter to start the assessment..."

    local test_dir="/tmp/rhcsa-test"
    rm -rf "$test_dir"
    mkdir -p "$test_dir"

    start_timer

    echo ""
    echo -e "${YELLOW}Complete the tasks now. Press Enter when finished...${NC}"
    read -r

    end_timer

    # Grading
    echo ""
    print_header "Grading Assessment" "$CYAN"

    cd "$test_dir"

    test_directory_exists "$test_dir/data" "Created data directory"
    test_directory_exists "$test_dir/data/backup" "Created data/backup directory"
    test_directory_exists "$test_dir/data/logs" "Created data/logs directory"
    test_directory_exists "$test_dir/data/config" "Created data/config directory"

    test_file_exists "$test_dir/data/config/app.conf" "Created app.conf file"
    test_file_contains "$test_dir/data/config/app.conf" "port=8080" "app.conf contains correct content"

    test_file_exists "$test_dir/data-backup.tar.gz" "Created archive"

    test_file_exists "$test_dir/data/logs/app.log" "Created app.log file"

    if [[ -f "$test_dir/data/config/app.conf" ]]; then
        test_file_permissions "$test_dir/data/config/app.conf" "640" "app.conf has correct permissions"
    fi

    end_exercise

    echo ""
    wait_for_user
}

# Run main function
main
