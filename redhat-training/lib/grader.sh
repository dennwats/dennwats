#!/bin/bash

# Automated grading system for practice exercises

# Initialize grading
init_grading() {
    TOTAL_TESTS=0
    PASSED_TESTS=0
    FAILED_TESTS=0
    CURRENT_EXERCISE=""
}

# Start a new exercise
start_exercise() {
    local exercise_name="$1"
    CURRENT_EXERCISE="$exercise_name"
    EXERCISE_TESTS=0
    EXERCISE_PASSED=0

    echo ""
    print_header "Exercise: $exercise_name" "$MAGENTA"
}

# End exercise and show results
end_exercise() {
    echo ""
    echo -e "${BOLD}${CYAN}Exercise Results:${NC}"
    echo -e "  Passed: ${GREEN}$EXERCISE_PASSED${NC}/$EXERCISE_TESTS"

    local percentage=$((EXERCISE_PASSED * 100 / EXERCISE_TESTS))
    if [[ $percentage -ge 80 ]]; then
        echo -e "  Grade: ${GREEN}${BOLD}PASS${NC} (${percentage}%)"
    elif [[ $percentage -ge 60 ]]; then
        echo -e "  Grade: ${YELLOW}${BOLD}PARTIAL${NC} (${percentage}%)"
    else
        echo -e "  Grade: ${RED}${BOLD}FAIL${NC} (${percentage}%)"
    fi

    # Update progress
    if [[ $percentage -ge 80 ]]; then
        update_module_progress "$CURRENT_TRACK" "$CURRENT_MODULE" "completed"
        return 0
    else
        update_module_progress "$CURRENT_TRACK" "$CURRENT_MODULE" "in_progress"
        return 1
    fi
}

# Test file exists
test_file_exists() {
    local file_path="$1"
    local description="$2"

    ((TOTAL_TESTS++))
    ((EXERCISE_TESTS++))

    if [[ -e "$file_path" ]]; then
        print_success "$description"
        ((PASSED_TESTS++))
        ((EXERCISE_PASSED++))
        return 0
    else
        print_error "$description - File not found: $file_path"
        ((FAILED_TESTS++))
        return 1
    fi
}

# Test file contains string
test_file_contains() {
    local file_path="$1"
    local pattern="$2"
    local description="$3"

    ((TOTAL_TESTS++))
    ((EXERCISE_TESTS++))

    if [[ -f "$file_path" ]] && grep -q "$pattern" "$file_path"; then
        print_success "$description"
        ((PASSED_TESTS++))
        ((EXERCISE_PASSED++))
        return 0
    else
        print_error "$description - Pattern not found: $pattern"
        ((FAILED_TESTS++))
        return 1
    fi
}

# Test directory exists
test_directory_exists() {
    local dir_path="$1"
    local description="$2"

    ((TOTAL_TESTS++))
    ((EXERCISE_TESTS++))

    if [[ -d "$dir_path" ]]; then
        print_success "$description"
        ((PASSED_TESTS++))
        ((EXERCISE_PASSED++))
        return 0
    else
        print_error "$description - Directory not found: $dir_path"
        ((FAILED_TESTS++))
        return 1
    fi
}

# Test file permissions
test_file_permissions() {
    local file_path="$1"
    local expected_perms="$2"
    local description="$3"

    ((TOTAL_TESTS++))
    ((EXERCISE_TESTS++))

    if [[ -e "$file_path" ]]; then
        local actual_perms=$(stat -c "%a" "$file_path" 2>/dev/null || stat -f "%A" "$file_path" 2>/dev/null)
        if [[ "$actual_perms" == "$expected_perms" ]]; then
            print_success "$description (permissions: $expected_perms)"
            ((PASSED_TESTS++))
            ((EXERCISE_PASSED++))
            return 0
        else
            print_error "$description - Expected: $expected_perms, Got: $actual_perms"
            ((FAILED_TESTS++))
            return 1
        fi
    else
        print_error "$description - File not found: $file_path"
        ((FAILED_TESTS++))
        return 1
    fi
}

# Test file owner
test_file_owner() {
    local file_path="$1"
    local expected_owner="$2"
    local description="$3"

    ((TOTAL_TESTS++))
    ((EXERCISE_TESTS++))

    if [[ -e "$file_path" ]]; then
        local actual_owner=$(stat -c "%U" "$file_path" 2>/dev/null || stat -f "%Su" "$file_path" 2>/dev/null)
        if [[ "$actual_owner" == "$expected_owner" ]]; then
            print_success "$description (owner: $expected_owner)"
            ((PASSED_TESTS++))
            ((EXERCISE_PASSED++))
            return 0
        else
            print_error "$description - Expected: $expected_owner, Got: $actual_owner"
            ((FAILED_TESTS++))
            return 1
        fi
    else
        print_error "$description - File not found: $file_path"
        ((FAILED_TESTS++))
        return 1
    fi
}

# Test command output
test_command_output() {
    local cmd="$1"
    local expected_pattern="$2"
    local description="$3"

    ((TOTAL_TESTS++))
    ((EXERCISE_TESTS++))

    local output=$(eval "$cmd" 2>&1)
    if echo "$output" | grep -q "$expected_pattern"; then
        print_success "$description"
        ((PASSED_TESTS++))
        ((EXERCISE_PASSED++))
        return 0
    else
        print_error "$description - Pattern not found in output: $expected_pattern"
        ((FAILED_TESTS++))
        return 1
    fi
}

# Test command success
test_command_success() {
    local cmd="$1"
    local description="$2"

    ((TOTAL_TESTS++))
    ((EXERCISE_TESTS++))

    if eval "$cmd" &>/dev/null; then
        print_success "$description"
        ((PASSED_TESTS++))
        ((EXERCISE_PASSED++))
        return 0
    else
        print_error "$description - Command failed: $cmd"
        ((FAILED_TESTS++))
        return 1
    fi
}

# Test service status
test_service_running() {
    local service_name="$1"
    local description="$2"

    ((TOTAL_TESTS++))
    ((EXERCISE_TESTS++))

    if systemctl is-active --quiet "$service_name" 2>/dev/null; then
        print_success "$description"
        ((PASSED_TESTS++))
        ((EXERCISE_PASSED++))
        return 0
    else
        print_error "$description - Service not running: $service_name"
        ((FAILED_TESTS++))
        return 1
    fi
}

# Show final score
show_final_score() {
    echo ""
    print_header "Final Score" "$GREEN"
    echo -e "Total Tests:  $TOTAL_TESTS"
    echo -e "Passed:       ${GREEN}$PASSED_TESTS${NC}"
    echo -e "Failed:       ${RED}$FAILED_TESTS${NC}"

    local percentage=$((PASSED_TESTS * 100 / TOTAL_TESTS))
    echo ""
    echo -e "Score: ${BOLD}${percentage}%${NC}"

    if [[ $percentage -ge 80 ]]; then
        echo -e "${GREEN}${BOLD}Excellent work!${NC}"
    elif [[ $percentage -ge 60 ]]; then
        echo -e "${YELLOW}${BOLD}Good effort! Review failed items.${NC}"
    else
        echo -e "${RED}${BOLD}Needs improvement. Practice more!${NC}"
    fi
}

# Custom test function
test_custom() {
    local test_function="$1"
    local description="$2"

    ((TOTAL_TESTS++))
    ((EXERCISE_TESTS++))

    if $test_function; then
        print_success "$description"
        ((PASSED_TESTS++))
        ((EXERCISE_PASSED++))
        return 0
    else
        print_error "$description"
        ((FAILED_TESTS++))
        return 1
    fi
}
