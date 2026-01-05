#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../../.." && pwd)"
LIB_DIR="$ROOT_DIR/lib"

source "$LIB_DIR/utils.sh"
source "$LIB_DIR/grader.sh"
source "$LIB_DIR/progress.sh"

CURRENT_TRACK="openshift"
CURRENT_MODULE="02-pods-deployments"

mark_module_started "$CURRENT_TRACK" "$CURRENT_MODULE"

main() {
    clear
    print_header "OpenShift: Pods TITLE_PLACEHOLDER Deployments" "$BLUE"

    echo -e "${BOLD}This module is under development.${NC}"
    echo ""
    echo "Coming soon with:"
    echo "  • Learning objectives"
    echo "  • Interactive lessons"
    echo "  • Practice exercises"
    echo "  • Graded assessments"
    echo ""
    
    wait_for_user "Press Enter to return to menu..."
}

main
