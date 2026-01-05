#!/bin/bash

# RHCSA Module 3: Users & Groups Management

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../../.." && pwd)"
LIB_DIR="$ROOT_DIR/lib"

source "$LIB_DIR/utils.sh"
source "$LIB_DIR/grader.sh"
source "$LIB_DIR/progress.sh"

CURRENT_TRACK="rhcsa"
CURRENT_MODULE="03-users-groups"

mark_module_started "$CURRENT_TRACK" "$CURRENT_MODULE"

main() {
    clear
    print_header "RHCSA: Users & Groups Management" "$BLUE"

    echo -e "${BOLD}Learning Objectives:${NC}"
    echo ""
    print_objective "1" "Create, delete, and modify local user accounts"
    print_objective "2" "Change passwords and adjust password aging"
    print_objective "3" "Create, delete, and modify local groups"
    print_objective "4" "Configure superuser access"
    echo ""

    wait_for_user

    while true; do
        clear
        print_header "Users & Groups Management" "$BLUE"
        echo -e "${GREEN}Choose an option:${NC}"
        echo ""
        echo "  1) Learn: User Management Commands"
        echo "  2) Learn: Group Management"
        echo "  3) Learn: Password Management"
        echo "  4) Learn: Sudo Configuration"
        echo ""
        echo "  5) Practice: Hands-on Exercises"
        echo "  6) Test: Graded Assessment"
        echo ""
        echo "  b) Back to Main Menu"
        echo ""
        echo -n "Enter your choice: "
        read -r choice

        case $choice in
            1) learn_user_management ;;
            2) learn_group_management ;;
            3) learn_password_management ;;
            4) learn_sudo ;;
            5) practice_exercises ;;
            6) graded_assessment ;;
            b|B) return 0 ;;
            *) print_error "Invalid choice"; sleep 1 ;;
        esac
    done
}

learn_user_management() {
    clear
    print_header "User Management Commands" "$CYAN"

    show_code "# Create a new user
useradd username
useradd -m -s /bin/bash -c 'Full Name' username
  -m: create home directory
  -s: specify shell
  -c: comment/full name
  -u: specify UID
  -G: supplementary groups

# Examples
useradd john
useradd -m -s /bin/bash -c 'John Doe' -G wheel john

# Modify user
usermod -aG wheel john     # Add to group
usermod -s /bin/zsh john   # Change shell
usermod -L john            # Lock account
usermod -U john            # Unlock account

# Delete user
userdel john              # Delete user (keep home)
userdel -r john           # Delete user and home directory

# View user info
id username
grep username /etc/passwd
finger username"

    echo ""
    echo -e "${BOLD}Important Files:${NC}"
    echo ""
    echo "/etc/passwd    - User account information"
    echo "/etc/shadow    - Encrypted passwords"
    echo "/etc/group     - Group information"
    echo "/etc/gshadow   - Secure group information"
    echo "/etc/skel/     - Default files for new users"
    echo ""

    wait_for_user
}

learn_group_management() {
    clear
    print_header "Group Management" "$CYAN"

    show_code "# Create group
groupadd developers
groupadd -g 1500 developers  # Specify GID

# Modify group
groupmod -n newname oldname  # Rename group
groupmod -g 1600 developers  # Change GID

# Delete group
groupdel developers

# Add user to group
usermod -aG groupname username
gpasswd -a username groupname

# Remove user from group
gpasswd -d username groupname

# View groups
groups username
id -Gn username
cat /etc/group"

    echo ""
    echo -e "${BOLD}Primary vs Supplementary Groups:${NC}"
    echo ""
    echo "Primary Group:     Set at user creation, in /etc/passwd"
    echo "Supplementary:     Additional groups, managed with usermod -aG"
    echo ""

    show_example "View user's groups" "groups john"
    show_example "Change primary group" "usermod -g developers john"
    show_example "Add to supplementary" "usermod -aG wheel,developers john"

    echo ""
    wait_for_user
}

learn_password_management() {
    clear
    print_header "Password Management" "$CYAN"

    show_code "# Set password
passwd username

# Password aging
chage -l username           # View aging info
chage -M 90 username        # Max 90 days
chage -m 7 username         # Min 7 days
chage -W 14 username        # Warn 14 days before
chage -I 30 username        # Inactive after 30 days
chage -E 2024-12-31 user    # Expiration date

# Force password change
passwd -e username
chage -d 0 username

# Lock/Unlock
passwd -l username          # Lock
passwd -u username          # Unlock
usermod -L username         # Lock (alternative)
usermod -U username         # Unlock (alternative)

# Check password status
passwd -S username"

    echo ""
    echo -e "${BOLD}Password Policy Files:${NC}"
    echo ""
    echo "/etc/login.defs    - Default password aging"
    echo "/etc/security/pwquality.conf - Password quality requirements"
    echo ""

    show_example "View password status" "passwd -S john"
    show_example "View aging info" "chage -l john"
    show_example "Expire password now" "chage -d 0 john"

    echo ""
    wait_for_user
}

learn_sudo() {
    clear
    print_header "Sudo Configuration" "$CYAN"

    show_code "# Edit sudoers file (ALWAYS use visudo!)
visudo

# Grant full sudo access
john ALL=(ALL) ALL

# Grant specific commands
john ALL=/usr/bin/systemctl, /usr/bin/dnf

# No password required
john ALL=(ALL) NOPASSWD: ALL

# Group sudo access
%wheel ALL=(ALL) ALL

# Aliases for commands
Cmnd_Alias NETWORKING = /sbin/ifconfig, /sbin/route
john ALL = NETWORKING

# Add user to wheel group (common for sudo)
usermod -aG wheel john"

    echo ""
    echo -e "${BOLD}Testing sudo access:${NC}"
    echo ""

    show_example "Run as sudo" "sudo command"
    show_example "Run as different user" "sudo -u username command"
    show_example "List sudo privileges" "sudo -l"
    show_example "Validate sudoers" "visudo -c"

    echo ""
    echo -e "${RED}WARNING: Never edit /etc/sudoers directly! Always use visudo!${NC}"
    echo ""

    wait_for_user
}

practice_exercises() {
    clear
    print_header "Practice Exercises" "$YELLOW"

    echo -e "${BOLD}Practice Tasks:${NC}"
    echo ""
    echo "NOTE: These require root/sudo access. Practice on a test system!"
    echo ""
    echo "1. Create user 'alice' with home directory and bash shell"
    echo "2. Create group 'developers'"
    echo "3. Add alice to developers group"
    echo "4. Set password to expire in 60 days for alice"
    echo "5. Create user 'bob' and make him sudo user (wheel group)"
    echo "6. Lock alice's account temporarily"
    echo "7. View alice's password aging information"
    echo ""

    echo -e "${CYAN}Example commands to practice:${NC}"
    show_code "sudo useradd -m -s /bin/bash alice
sudo groupadd developers
sudo usermod -aG developers alice
sudo chage -M 60 alice
sudo useradd -m -s /bin/bash -G wheel bob
sudo passwd -l alice
sudo chage -l alice"

    echo ""
    wait_for_user
}

graded_assessment() {
    clear
    print_header "Graded Assessment" "$MAGENTA"

    echo -e "${RED}WARNING: This assessment requires root access!${NC}"
    echo -e "${YELLOW}Make sure you're running this on a test system.${NC}"
    echo ""
    echo -e "Continue? (y/N): "
    read -r confirm

    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        return 0
    fi

    init_grading
    start_exercise "Users & Groups Assessment"

    echo ""
    echo -e "${BOLD}Tasks to complete:${NC}"
    echo ""
    echo "1. Create group 'webadmins' with GID 2000"
    echo "2. Create user 'webuser' with:"
    echo "   - Home directory"
    echo "   - Bash shell"
    echo "   - Primary group: webadmins"
    echo "   - Comment: 'Web Administrator'"
    echo "3. Set password max age to 90 days for webuser"
    echo "4. Create user 'dbuser' and add to wheel group"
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

    test_command_success "getent group webadmins" "Group webadmins exists"
    test_command_output "getent group webadmins" "2000" "Group webadmins has GID 2000"

    test_command_success "id webuser" "User webuser exists"
    test_command_output "grep webuser /etc/passwd" "/home/webuser" "webuser has home directory"
    test_command_output "grep webuser /etc/passwd" "/bin/bash" "webuser has bash shell"
    test_command_output "id -gn webuser" "webadmins" "webuser primary group is webadmins"

    if command -v chage &>/dev/null && id webuser &>/dev/null; then
        local max_days=$(chage -l webuser 2>/dev/null | grep "Maximum" | awk '{print $NF}')
        if [[ "$max_days" == "90" ]]; then
            print_success "webuser password max age is 90 days"
            ((EXERCISE_PASSED++))
        else
            print_error "webuser password max age should be 90 days"
        fi
        ((EXERCISE_TESTS++))
        ((TOTAL_TESTS++))
    fi

    test_command_success "id dbuser" "User dbuser exists"
    test_command_output "groups dbuser" "wheel" "dbuser is in wheel group"

    end_exercise

    echo ""
    echo -e "${YELLOW}Clean up test users/groups? (y/N):${NC} "
    read -r cleanup
    if [[ "$cleanup" =~ ^[Yy]$ ]]; then
        sudo userdel -r webuser 2>/dev/null
        sudo userdel -r dbuser 2>/dev/null
        sudo groupdel webadmins 2>/dev/null
        print_success "Cleanup completed"
    fi

    echo ""
    wait_for_user
}

main
