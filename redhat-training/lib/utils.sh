#!/bin/bash

# Utility functions for the training system

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'
BOLD='\033[1m'

# Print section header
print_header() {
    local title="$1"
    local color="${2:-$CYAN}"
    echo ""
    echo -e "${BOLD}${color}================================================${NC}"
    echo -e "${BOLD}${color}  $title${NC}"
    echo -e "${BOLD}${color}================================================${NC}"
    echo ""
}

# Print success message
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

# Print error message
print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Print warning message
print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

# Print info message
print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

# Print objective
print_objective() {
    local num="$1"
    local text="$2"
    echo -e "${BOLD}${YELLOW}Objective $num:${NC} $text"
}

# Wait for user
wait_for_user() {
    local message="${1:-Press Enter to continue...}"
    echo ""
    read -p "$message"
}

# Check if command exists
command_exists() {
    command -v "$1" &> /dev/null
}

# Run command and show result
run_and_show() {
    local cmd="$1"
    echo -e "${BLUE}Running: ${BOLD}$cmd${NC}"
    eval "$cmd"
    echo ""
}

# Create a practice environment
create_practice_env() {
    local env_name="$1"
    local env_dir="/tmp/redhat-training/$env_name"

    rm -rf "$env_dir"
    mkdir -p "$env_dir"
    echo "$env_dir"
}

# Clean practice environment
clean_practice_env() {
    local env_dir="$1"
    if [[ -d "$env_dir" ]]; then
        rm -rf "$env_dir"
    fi
}

# Show example
show_example() {
    local title="$1"
    local cmd="$2"

    echo -e "${BOLD}${CYAN}Example: $title${NC}"
    echo -e "${GREEN}$ $cmd${NC}"
    echo ""
}

# Timer for exercises
start_timer() {
    TIMER_START=$(date +%s)
}

end_timer() {
    local end_time=$(date +%s)
    local duration=$((end_time - TIMER_START))
    local minutes=$((duration / 60))
    local seconds=$((duration % 60))
    echo -e "${CYAN}Time taken: ${minutes}m ${seconds}s${NC}"
}

# Display code block
show_code() {
    local code="$1"
    echo -e "${BOLD}${MAGENTA}───────────────────────────────────────${NC}"
    echo -e "${code}"
    echo -e "${BOLD}${MAGENTA}───────────────────────────────────────${NC}"
}

# Ask yes/no question
ask_yes_no() {
    local question="$1"
    local answer

    while true; do
        read -p "$question (y/n): " answer
        case $answer in
            [Yy]*) return 0 ;;
            [Nn]*) return 1 ;;
            *) echo "Please answer yes (y) or no (n)." ;;
        esac
    done
}
