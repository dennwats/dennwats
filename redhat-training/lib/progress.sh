#!/bin/bash

# Progress tracking system

# Initialize progress file
init_progress() {
    mkdir -p "$DATA_DIR"

    if [[ ! -f "$PROGRESS_FILE" ]]; then
        cat > "$PROGRESS_FILE" <<'EOF'
{
  "rhcsa": {
    "01-essential-tools": "not_started",
    "02-file-systems": "not_started",
    "03-users-groups": "not_started",
    "04-permissions": "not_started",
    "05-selinux": "not_started",
    "06-networking": "not_started",
    "07-storage": "not_started",
    "08-boot-process": "not_started",
    "09-containers": "not_started"
  },
  "rhce": {
    "01-ansible-basics": "not_started",
    "02-playbooks": "not_started",
    "03-roles": "not_started",
    "04-advanced-automation": "not_started",
    "05-vault-security": "not_started",
    "06-troubleshooting": "not_started"
  },
  "openshift": {
    "01-introduction": "not_started",
    "02-pods-deployments": "not_started",
    "03-services-routes": "not_started",
    "04-storage": "not_started",
    "05-security": "not_started",
    "06-builds": "not_started",
    "07-monitoring": "not_started"
  },
  "stats": {
    "rhcsa_completed": 0,
    "rhce_completed": 0,
    "openshift_completed": 0,
    "total_time_minutes": 0,
    "last_activity": ""
  }
}
EOF
    fi
}

# Update module progress
update_module_progress() {
    local track="$1"
    local module="$2"
    local status="$3"  # not_started, in_progress, completed

    # Simple update using sed (works without jq)
    local temp_file=$(mktemp)
    sed "s|\"$module\": \"[^\"]*\"|\"$module\": \"$status\"|g" "$PROGRESS_FILE" > "$temp_file"
    mv "$temp_file" "$PROGRESS_FILE"

    # Update last activity
    local now=$(date "+%Y-%m-%d %H:%M:%S")
    sed "s|\"last_activity\": \"[^\"]*\"|\"last_activity\": \"$now\"|g" "$PROGRESS_FILE" > "$temp_file"
    mv "$temp_file" "$PROGRESS_FILE"

    # Update completed count if status is completed
    if [[ "$status" == "completed" ]]; then
        update_completed_count "$track"
    fi
}

# Update completed count
update_completed_count() {
    local track="$1"
    local count=$(grep -A 20 "\"$track\":" "$PROGRESS_FILE" | grep -c "\"completed\"")

    local temp_file=$(mktemp)
    sed "s|\"${track}_completed\": [0-9]*|\"${track}_completed\": $count|g" "$PROGRESS_FILE" > "$temp_file"
    mv "$temp_file" "$PROGRESS_FILE"
}

# Get module status
get_module_status() {
    local track="$1"
    local module="$2"

    grep -A 1 "\"$module\"" "$PROGRESS_FILE" | tail -1 | sed 's/.*: "\([^"]*\)".*/\1/'
}

# Show progress
show_progress() {
    clear
    print_header "Training Progress" "$GREEN"

    echo -e "${BOLD}${BLUE}RHCSA Progress:${NC}"
    show_track_progress "rhcsa"
    echo ""

    echo -e "${BOLD}${MAGENTA}RHCE Progress:${NC}"
    show_track_progress "rhce"
    echo ""

    echo -e "${BOLD}${CYAN}OpenShift Progress:${NC}"
    show_track_progress "openshift"
    echo ""

    # Show statistics
    local last_activity=$(grep "last_activity" "$PROGRESS_FILE" | sed 's/.*: "\([^"]*\)".*/\1/')
    if [[ -n "$last_activity" && "$last_activity" != "" ]]; then
        echo -e "${BOLD}Last Activity:${NC} $last_activity"
    fi
}

# Show track progress
show_track_progress() {
    local track="$1"
    local completed=0
    local total=0
    local in_progress=0

    # Count modules
    while IFS= read -r line; do
        if echo "$line" | grep -q "\"completed\""; then
            ((completed++))
        elif echo "$line" | grep -q "\"in_progress\""; then
            ((in_progress++))
        fi
        ((total++))
    done < <(grep -A 20 "\"$track\":" "$PROGRESS_FILE" | grep -E "(not_started|in_progress|completed)")

    local percentage=0
    if [[ $total -gt 0 ]]; then
        percentage=$((completed * 100 / total))
    fi

    echo -e "  Completed: ${GREEN}$completed${NC}/$total modules (${percentage}%)"
    if [[ $in_progress -gt 0 ]]; then
        echo -e "  In Progress: ${YELLOW}$in_progress${NC} modules"
    fi

    # Progress bar
    local bar_length=30
    local filled=$((percentage * bar_length / 100))
    local empty=$((bar_length - filled))

    echo -n "  ["
    for ((i=0; i<filled; i++)); do echo -n "█"; done
    for ((i=0; i<empty; i++)); do echo -n "░"; done
    echo "]"
}

# Reset progress
reset_progress() {
    rm -f "$PROGRESS_FILE"
    init_progress
}

# Mark module as started
mark_module_started() {
    local track="$1"
    local module="$2"

    local current_status=$(get_module_status "$track" "$module")
    if [[ "$current_status" == "not_started" ]]; then
        update_module_progress "$track" "$module" "in_progress"
    fi
}

# Get overall completion percentage
get_completion_percentage() {
    local track="$1"
    local completed=$(grep -A 20 "\"$track\":" "$PROGRESS_FILE" | grep -c "\"completed\"")
    local total=$(grep -A 20 "\"$track\":" "$PROGRESS_FILE" | grep -c -E "(not_started|in_progress|completed)")

    if [[ $total -gt 0 ]]; then
        echo $((completed * 100 / total))
    else
        echo 0
    fi
}
