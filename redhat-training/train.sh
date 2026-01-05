#!/bin/bash

# Red Hat Training System - Main Launcher
# Interactive training system for RHCSA, RHCE, and OpenShift certifications

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIB_DIR="$SCRIPT_DIR/lib"
DATA_DIR="$SCRIPT_DIR/data"
PROGRESS_FILE="$DATA_DIR/progress.json"

# Source library files
source "$LIB_DIR/utils.sh"
source "$LIB_DIR/progress.sh"
source "$LIB_DIR/grader.sh"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color
BOLD='\033[1m'

# Initialize progress tracking
init_progress

# Main menu
show_main_menu() {
    clear
    echo -e "${BOLD}${CYAN}================================================${NC}"
    echo -e "${BOLD}${CYAN}    Red Hat Certification Training System${NC}"
    echo -e "${BOLD}${CYAN}================================================${NC}"
    echo ""
    echo -e "${GREEN}Select a certification track:${NC}"
    echo ""
    echo -e "  ${BOLD}1)${NC} RHCSA - Red Hat Certified System Administrator"
    echo -e "  ${BOLD}2)${NC} RHCE  - Red Hat Certified Engineer"
    echo -e "  ${BOLD}3)${NC} OpenShift - OpenShift Administrator"
    echo ""
    echo -e "  ${BOLD}4)${NC} View Progress"
    echo -e "  ${BOLD}5)${NC} Reset Progress"
    echo -e "  ${BOLD}q)${NC} Quit"
    echo ""
    echo -n -e "${YELLOW}Enter your choice: ${NC}"
}

# RHCSA Menu
show_rhcsa_menu() {
    clear
    echo -e "${BOLD}${BLUE}================================================${NC}"
    echo -e "${BOLD}${BLUE}    RHCSA Training Modules${NC}"
    echo -e "${BOLD}${BLUE}================================================${NC}"
    echo ""
    echo -e "${GREEN}Select a module:${NC}"
    echo ""
    echo -e "  ${BOLD}1)${NC} Essential Tools & Commands"
    echo -e "  ${BOLD}2)${NC} File Systems & Storage"
    echo -e "  ${BOLD}3)${NC} Users & Groups Management"
    echo -e "  ${BOLD}4)${NC} File Permissions & ACLs"
    echo -e "  ${BOLD}5)${NC} SELinux Basics"
    echo -e "  ${BOLD}6)${NC} Networking Configuration"
    echo -e "  ${BOLD}7)${NC} LVM & Disk Management"
    echo -e "  ${BOLD}8)${NC} Boot Process & Systemd"
    echo -e "  ${BOLD}9)${NC} Container Management (Podman)"
    echo ""
    echo -e "  ${BOLD}b)${NC} Back to Main Menu"
    echo ""
    echo -n -e "${YELLOW}Enter your choice: ${NC}"
}

# RHCE Menu
show_rhce_menu() {
    clear
    echo -e "${BOLD}${MAGENTA}================================================${NC}"
    echo -e "${BOLD}${MAGENTA}    RHCE Training Modules${NC}"
    echo -e "${BOLD}${MAGENTA}================================================${NC}"
    echo ""
    echo -e "${GREEN}Select a module:${NC}"
    echo ""
    echo -e "  ${BOLD}1)${NC} Ansible Fundamentals"
    echo -e "  ${BOLD}2)${NC} Ansible Playbooks & Variables"
    echo -e "  ${BOLD}3)${NC} Ansible Roles & Galaxy"
    echo -e "  ${BOLD}4)${NC} Advanced Automation & Jinja2"
    echo -e "  ${BOLD}5)${NC} Ansible Vault & Security"
    echo -e "  ${BOLD}6)${NC} Troubleshooting Playbooks"
    echo ""
    echo -e "  ${BOLD}b)${NC} Back to Main Menu"
    echo ""
    echo -n -e "${YELLOW}Enter your choice: ${NC}"
}

# OpenShift Menu
show_openshift_menu() {
    clear
    echo -e "${BOLD}${CYAN}================================================${NC}"
    echo -e "${BOLD}${CYAN}    OpenShift Administrator Training${NC}"
    echo -e "${BOLD}${CYAN}================================================${NC}"
    echo ""
    echo -e "${GREEN}Select a module:${NC}"
    echo ""
    echo -e "  ${BOLD}1)${NC} OpenShift Introduction & CLI"
    echo -e "  ${BOLD}2)${NC} Pods & Deployments"
    echo -e "  ${BOLD}3)${NC} Services & Routes"
    echo -e "  ${BOLD}4)${NC} Persistent Storage"
    echo -e "  ${BOLD}5)${NC} Security & RBAC"
    echo -e "  ${BOLD}6)${NC} Builds & Image Streams"
    echo -e "  ${BOLD}7)${NC} Monitoring & Logging"
    echo ""
    echo -e "  ${BOLD}b)${NC} Back to Main Menu"
    echo ""
    echo -n -e "${YELLOW}Enter your choice: ${NC}"
}

# Run module
run_module() {
    local track=$1
    local module=$2
    local module_script="$SCRIPT_DIR/$track/modules/$module/module.sh"

    if [[ -f "$module_script" ]]; then
        bash "$module_script"
    else
        echo -e "${RED}Module not found: $module_script${NC}"
        sleep 2
    fi
}

# Main loop
main() {
    while true; do
        show_main_menu
        read -r choice

        case $choice in
            1)
                while true; do
                    show_rhcsa_menu
                    read -r rhcsa_choice
                    case $rhcsa_choice in
                        1) run_module "rhcsa" "01-essential-tools" ;;
                        2) run_module "rhcsa" "02-file-systems" ;;
                        3) run_module "rhcsa" "03-users-groups" ;;
                        4) run_module "rhcsa" "04-permissions" ;;
                        5) run_module "rhcsa" "05-selinux" ;;
                        6) run_module "rhcsa" "06-networking" ;;
                        7) run_module "rhcsa" "07-storage" ;;
                        8) run_module "rhcsa" "08-boot-process" ;;
                        9) run_module "rhcsa" "09-containers" ;;
                        b|B) break ;;
                        *) echo -e "${RED}Invalid choice${NC}"; sleep 1 ;;
                    esac
                done
                ;;
            2)
                while true; do
                    show_rhce_menu
                    read -r rhce_choice
                    case $rhce_choice in
                        1) run_module "rhce" "01-ansible-basics" ;;
                        2) run_module "rhce" "02-playbooks" ;;
                        3) run_module "rhce" "03-roles" ;;
                        4) run_module "rhce" "04-advanced-automation" ;;
                        5) run_module "rhce" "05-vault-security" ;;
                        6) run_module "rhce" "06-troubleshooting" ;;
                        b|B) break ;;
                        *) echo -e "${RED}Invalid choice${NC}"; sleep 1 ;;
                    esac
                done
                ;;
            3)
                while true; do
                    show_openshift_menu
                    read -r oc_choice
                    case $oc_choice in
                        1) run_module "openshift" "01-introduction" ;;
                        2) run_module "openshift" "02-pods-deployments" ;;
                        3) run_module "openshift" "03-services-routes" ;;
                        4) run_module "openshift" "04-storage" ;;
                        5) run_module "openshift" "05-security" ;;
                        6) run_module "openshift" "06-builds" ;;
                        7) run_module "openshift" "07-monitoring" ;;
                        b|B) break ;;
                        *) echo -e "${RED}Invalid choice${NC}"; sleep 1 ;;
                    esac
                done
                ;;
            4)
                show_progress
                echo ""
                read -p "Press Enter to continue..."
                ;;
            5)
                echo -e "${YELLOW}Are you sure you want to reset all progress? (y/N)${NC}"
                read -r confirm
                if [[ "$confirm" =~ ^[Yy]$ ]]; then
                    reset_progress
                    echo -e "${GREEN}Progress reset successfully!${NC}"
                    sleep 2
                fi
                ;;
            q|Q)
                echo -e "${GREEN}Thank you for using Red Hat Training System!${NC}"
                exit 0
                ;;
            *)
                echo -e "${RED}Invalid choice${NC}"
                sleep 1
                ;;
        esac
    done
}

# Run main
main
