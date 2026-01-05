#!/bin/bash

# RHCE Module 1: Ansible Fundamentals

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../../.." && pwd)"
LIB_DIR="$ROOT_DIR/lib"

source "$LIB_DIR/utils.sh"
source "$LIB_DIR/grader.sh"
source "$LIB_DIR/progress.sh"

CURRENT_TRACK="rhce"
CURRENT_MODULE="01-ansible-basics"

mark_module_started "$CURRENT_TRACK" "$CURRENT_MODULE"

main() {
    clear
    print_header "RHCE: Ansible Fundamentals" "$MAGENTA"

    echo -e "${BOLD}Learning Objectives:${NC}"
    echo ""
    print_objective "1" "Install and configure Ansible"
    print_objective "2" "Create and manage inventory files"
    print_objective "3" "Run ad-hoc commands"
    print_objective "4" "Understand Ansible configuration"
    print_objective "5" "Work with modules and documentation"
    echo ""

    wait_for_user

    while true; do
        clear
        print_header "Ansible Fundamentals" "$MAGENTA"
        echo -e "${GREEN}Choose an option:${NC}"
        echo ""
        echo "  1) Learn: Ansible Installation & Configuration"
        echo "  2) Learn: Inventory Files"
        echo "  3) Learn: Ad-hoc Commands"
        echo "  4) Learn: Ansible Modules"
        echo ""
        echo "  5) Practice: Hands-on Exercises"
        echo "  6) Test: Graded Assessment"
        echo ""
        echo "  b) Back to Main Menu"
        echo ""
        echo -n "Enter your choice: "
        read -r choice

        case $choice in
            1) learn_installation ;;
            2) learn_inventory ;;
            3) learn_adhoc ;;
            4) learn_modules ;;
            5) practice_exercises ;;
            6) graded_assessment ;;
            b|B) return 0 ;;
            *) print_error "Invalid choice"; sleep 1 ;;
        esac
    done
}

learn_installation() {
    clear
    print_header "Ansible Installation & Configuration" "$CYAN"

    show_code "# Install Ansible (RHEL/CentOS)
sudo dnf install ansible-core -y

# Install Ansible (Ubuntu/Debian)
sudo apt update
sudo apt install ansible -y

# Verify installation
ansible --version

# Create ansible.cfg
cat > ansible.cfg << EOF
[defaults]
inventory = ./inventory
remote_user = ansible
host_key_checking = False
retry_files_enabled = False
roles_path = ./roles

[privilege_escalation]
become = True
become_method = sudo
become_user = root
become_ask_pass = False
EOF"

    echo ""
    echo -e "${BOLD}Configuration File Locations (priority order):${NC}"
    echo ""
    echo "1. ANSIBLE_CONFIG environment variable"
    echo "2. ./ansible.cfg (current directory)"
    echo "3. ~/.ansible.cfg (home directory)"
    echo "4. /etc/ansible/ansible.cfg"
    echo ""

    show_example "Check configuration" "ansible-config dump"
    show_example "View config file in use" "ansible-config view"
    show_example "List all settings" "ansible-config list"

    echo ""
    wait_for_user
}

learn_inventory() {
    clear
    print_header "Inventory Files" "$CYAN"

    show_code "# Simple Inventory (INI format)
# File: inventory

[webservers]
web1.example.com
web2.example.com

[databases]
db1.example.com
db2.example.com

[production:children]
webservers
databases

# Variables
[webservers:vars]
http_port=80
max_clients=200

# Host-specific variables
web1.example.com ansible_host=192.168.1.10 ansible_port=2222"

    echo ""

    show_code "# YAML Inventory Format
# File: inventory.yml

all:
  children:
    webservers:
      hosts:
        web1.example.com:
          ansible_host: 192.168.1.10
        web2.example.com:
      vars:
        http_port: 80
    databases:
      hosts:
        db1.example.com:
        db2.example.com:"

    echo ""
    echo -e "${BOLD}Useful Commands:${NC}"
    echo ""

    show_example "List inventory" "ansible-inventory --list"
    show_example "Graph inventory" "ansible-inventory --graph"
    show_example "Test connectivity" "ansible all -m ping"
    show_example "Target specific hosts" "ansible webservers -m ping"

    echo ""
    wait_for_user
}

learn_adhoc() {
    clear
    print_header "Ad-hoc Commands" "$CYAN"

    echo -e "${BOLD}Ad-hoc Command Syntax:${NC}"
    echo ""
    echo "ansible <host-pattern> -m <module> -a '<module-arguments>'"
    echo ""

    show_code "# Common Ad-hoc Commands

# Ping all hosts
ansible all -m ping

# Run shell command
ansible all -m shell -a 'uptime'
ansible webservers -m command -a 'df -h'

# Copy files
ansible all -m copy -a 'src=/etc/hosts dest=/tmp/hosts'

# Install package
ansible webservers -m dnf -a 'name=httpd state=present' -b

# Manage services
ansible webservers -m service -a 'name=httpd state=started' -b

# Create users
ansible all -m user -a 'name=john state=present' -b

# Gather facts
ansible all -m setup

# Check disk space
ansible all -m shell -a 'df -h'

# Reboot servers
ansible databases -m reboot -b"

    echo ""
    echo -e "${BOLD}Options:${NC}"
    echo ""
    echo "-m MODULE    : Module to use"
    echo "-a ARGS      : Module arguments"
    echo "-b           : Become (sudo)"
    echo "-K           : Ask for sudo password"
    echo "-i INVENTORY : Specify inventory file"
    echo "-u USER      : SSH user"
    echo "-f N         : Fork N processes (parallel)"
    echo "--check      : Dry run"
    echo ""

    wait_for_user
}

learn_modules() {
    clear
    print_header "Ansible Modules" "$CYAN"

    echo -e "${BOLD}Common Modules:${NC}"
    echo ""

    show_code "# Command & Shell
command  - Execute commands (no shell processing)
shell    - Execute shell commands
script   - Execute scripts

# Files
copy     - Copy files
template - Template files (Jinja2)
file     - Manage files/directories
lineinfile - Manage lines in files
fetch    - Fetch files from remote

# Package Management
dnf/yum  - Manage packages (RHEL/CentOS)
apt      - Manage packages (Ubuntu/Debian)

# Service Management
service  - Manage services
systemd  - Manage systemd services

# User Management
user     - Manage users
group    - Manage groups

# Others
ping     - Test connectivity
setup    - Gather facts
debug    - Print variables
reboot   - Reboot systems"

    echo ""
    echo -e "${BOLD}Module Documentation:${NC}"
    echo ""

    show_example "List all modules" "ansible-doc -l"
    show_example "Module documentation" "ansible-doc dnf"
    show_example "Module examples" "ansible-doc -s dnf"
    show_example "Search modules" "ansible-doc -l | grep user"

    echo ""
    wait_for_user
}

practice_exercises() {
    clear
    print_header "Practice Exercises" "$YELLOW"

    local practice_dir="/tmp/ansible-practice"
    rm -rf "$practice_dir"
    mkdir -p "$practice_dir"
    cd "$practice_dir"

    echo -e "${BOLD}Practice Tasks:${NC}"
    echo ""
    echo "1. Create ansible.cfg with basic configuration"
    echo "2. Create inventory file with localhost"
    echo "3. Test connection with ping module"
    echo "4. Use ad-hoc command to check disk space"
    echo "5. Create a directory /tmp/ansible-test using ad-hoc command"
    echo ""
    echo -e "${GREEN}Work directory: $practice_dir${NC}"
    echo ""

    show_code "# Example solutions:

# 1. Create ansible.cfg
cat > ansible.cfg << EOF
[defaults]
inventory = ./inventory
host_key_checking = False
EOF

# 2. Create inventory
cat > inventory << EOF
[local]
localhost ansible_connection=local
EOF

# 3. Test ping
ansible all -m ping

# 4. Check disk space
ansible all -m shell -a 'df -h'

# 5. Create directory
ansible all -m file -a 'path=/tmp/ansible-test state=directory mode=0755'"

    echo ""
    wait_for_user
}

graded_assessment() {
    clear
    print_header "Graded Assessment" "$MAGENTA"

    init_grading
    start_exercise "Ansible Basics Assessment"

    local test_dir="/tmp/ansible-test"
    rm -rf "$test_dir"
    mkdir -p "$test_dir"
    cd "$test_dir"

    echo -e "${BOLD}Tasks to complete in $test_dir:${NC}"
    echo ""
    echo "1. Create ansible.cfg with:"
    echo "   - inventory = ./inventory"
    echo "   - host_key_checking = False"
    echo "2. Create inventory file with localhost"
    echo "3. Create playbook test.yml that uses debug module to print 'Hello Ansible'"
    echo ""

    wait_for_user "Press Enter to start..."

    start_timer
    echo ""
    echo -e "${YELLOW}Complete the tasks now. Press Enter when finished...${NC}"
    read -r

    end_timer

    # Grading
    echo ""
    print_header "Grading Assessment" "$CYAN"

    test_file_exists "$test_dir/ansible.cfg" "Created ansible.cfg"
    test_file_contains "$test_dir/ansible.cfg" "inventory" "ansible.cfg contains inventory setting"
    test_file_contains "$test_dir/ansible.cfg" "host_key_checking" "ansible.cfg contains host_key_checking"

    test_file_exists "$test_dir/inventory" "Created inventory file"
    test_file_contains "$test_dir/inventory" "localhost" "inventory contains localhost"

    test_file_exists "$test_dir/test.yml" "Created test.yml playbook"
    test_file_contains "$test_dir/test.yml" "debug" "Playbook uses debug module"

    end_exercise

    echo ""
    wait_for_user
}

main
