#!/bin/bash

# OpenShift Module 1: Introduction & CLI

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../../.." && pwd)"
LIB_DIR="$ROOT_DIR/lib"

source "$LIB_DIR/utils.sh"
source "$LIB_DIR/grader.sh"
source "$LIB_DIR/progress.sh"

CURRENT_TRACK="openshift"
CURRENT_MODULE="01-introduction"

mark_module_started "$CURRENT_TRACK" "$CURRENT_MODULE"

main() {
    clear
    print_header "OpenShift: Introduction & CLI" "$CYAN"

    echo -e "${BOLD}Learning Objectives:${NC}"
    echo ""
    print_objective "1" "Understand OpenShift architecture and components"
    print_objective "2" "Install and configure the oc CLI"
    print_objective "3" "Authenticate and manage contexts"
    print_objective "4" "Navigate OpenShift resources"
    print_objective "5" "Use basic oc commands"
    echo ""

    wait_for_user

    while true; do
        clear
        print_header "OpenShift Introduction & CLI" "$CYAN"
        echo -e "${GREEN}Choose an option:${NC}"
        echo ""
        echo "  1) Learn: OpenShift Architecture"
        echo "  2) Learn: oc CLI Basics"
        echo "  3) Learn: Authentication & Contexts"
        echo "  4) Learn: Resource Management"
        echo ""
        echo "  5) Practice: Hands-on Exercises"
        echo "  6) Test: Graded Assessment"
        echo ""
        echo "  b) Back to Main Menu"
        echo ""
        echo -n "Enter your choice: "
        read -r choice

        case $choice in
            1) learn_architecture ;;
            2) learn_cli_basics ;;
            3) learn_authentication ;;
            4) learn_resources ;;
            5) practice_exercises ;;
            6) graded_assessment ;;
            b|B) return 0 ;;
            *) print_error "Invalid choice"; sleep 1 ;;
        esac
    done
}

learn_architecture() {
    clear
    print_header "OpenShift Architecture" "$CYAN"

    echo -e "${BOLD}OpenShift Components:${NC}"
    echo ""
    echo "Control Plane:"
    echo "  • API Server      - REST API for all operations"
    echo "  • etcd            - Distributed key-value store"
    echo "  • Controller Manager - Resource lifecycle management"
    echo "  • Scheduler       - Pod placement on nodes"
    echo ""
    echo "Compute Nodes:"
    echo "  • Kubelet         - Node agent"
    echo "  • Container Runtime - Runs containers (CRI-O)"
    echo "  • Kube Proxy      - Network proxy"
    echo ""
    echo "Additional Components:"
    echo "  • Image Registry  - Internal container registry"
    echo "  • Router          - Ingress controller"
    echo "  • Web Console     - Web-based management UI"
    echo "  • Monitoring      - Prometheus & Grafana"
    echo ""

    echo -e "${BOLD}OpenShift vs Kubernetes:${NC}"
    echo ""
    echo "OpenShift adds:"
    echo "  • Built-in CI/CD (BuildConfigs, ImageStreams)"
    echo "  • Enhanced security (SCCs, built-in registry)"
    echo "  • Developer-friendly features (oc new-app, S2I)"
    echo "  • Web console with better UX"
    echo "  • Integrated monitoring and logging"
    echo ""

    wait_for_user
}

learn_cli_basics() {
    clear
    print_header "oc CLI Basics" "$CYAN"

    show_code "# Install oc CLI (Linux)
wget https://mirror.openshift.com/pub/openshift-v4/clients/ocp/latest/openshift-client-linux.tar.gz
tar -xzf openshift-client-linux.tar.gz
sudo mv oc kubectl /usr/local/bin/
oc version

# Basic Commands
oc <command> <resource> <options>

# Get help
oc help
oc <command> --help
oc explain <resource>

# Common resource shortcuts
po   - pods
svc  - services
deploy - deployments
rc   - replicationcontrollers
pvc  - persistentvolumeclaims
cm   - configmaps"

    echo ""
    echo -e "${BOLD}Basic oc Commands:${NC}"
    echo ""

    show_code "# Login
oc login https://api.cluster.example.com:6443

# View current context
oc whoami
oc project

# List resources
oc get pods
oc get all
oc get nodes

# Describe resources
oc describe pod <pod-name>

# Create resources
oc create -f file.yaml
oc apply -f file.yaml

# Delete resources
oc delete pod <pod-name>
oc delete -f file.yaml

# Execute commands in pods
oc exec <pod-name> -- command
oc rsh <pod-name>

# View logs
oc logs <pod-name>
oc logs -f <pod-name>  # follow"

    echo ""
    wait_for_user
}

learn_authentication() {
    clear
    print_header "Authentication & Contexts" "$CYAN"

    show_code "# Login to cluster
oc login https://api.cluster.example.com:6443
oc login --token=<token> --server=https://api.cluster.example.com:6443

# View current user
oc whoami
oc whoami --show-token
oc whoami --show-server

# Projects (namespaces)
oc projects
oc project myproject
oc new-project myproject
oc delete project myproject

# Contexts
oc config view
oc config get-contexts
oc config use-context <context-name>
oc config current-context

# Switch between projects
oc project project1
oc project project2"

    echo ""
    echo -e "${BOLD}Configuration File:${NC}"
    echo ""
    echo "Location: ~/.kube/config"
    echo ""
    echo "Contains:"
    echo "  • Clusters - API server URLs"
    echo "  • Users - Authentication credentials"
    echo "  • Contexts - Cluster + User + Namespace combinations"
    echo ""

    show_example "View config" "oc config view"
    show_example "View current context" "oc config current-context"
    show_example "List contexts" "oc config get-contexts"

    echo ""
    wait_for_user
}

learn_resources() {
    clear
    print_header "Resource Management" "$CYAN"

    show_code "# List resources
oc get pods
oc get pods -n <namespace>
oc get pods --all-namespaces
oc get pods -o wide
oc get pods -o yaml
oc get pods -o json

# Filter with labels
oc get pods -l app=web
oc get pods -l 'app in (web,db)'

# Describe resources
oc describe pod <pod-name>
oc describe node <node-name>

# Edit resources
oc edit pod <pod-name>

# Scale deployments
oc scale deployment <name> --replicas=3

# Expose services
oc expose service <service-name>

# Port forwarding
oc port-forward <pod-name> 8080:80

# Resource quotas and limits
oc describe quota
oc describe limits"

    echo ""
    echo -e "${BOLD}Common Resource Types:${NC}"
    echo ""
    echo "Workloads:        pods, deployments, statefulsets, jobs"
    echo "Services:         services, routes, ingress"
    echo "Storage:          pvc, pv, storageclass"
    echo "Configuration:    configmaps, secrets"
    echo "Build:            buildconfigs, imagestreams, builds"
    echo "RBAC:             roles, rolebindings, serviceaccounts"
    echo ""

    show_example "Get all resources" "oc get all"
    show_example "Get API resources" "oc api-resources"
    show_example "Explain resource" "oc explain pod.spec.containers"

    echo ""
    wait_for_user
}

practice_exercises() {
    clear
    print_header "Practice Exercises" "$YELLOW"

    echo -e "${BOLD}Practice Tasks:${NC}"
    echo ""
    echo "NOTE: These require access to an OpenShift cluster!"
    echo ""
    echo "1. Install oc CLI tool"
    echo "2. Login to an OpenShift cluster (if available)"
    echo "3. Create a new project called 'test-project'"
    echo "4. List all pods in the project"
    echo "5. View your current context"
    echo "6. Explore available API resources"
    echo ""

    echo -e "${CYAN}Example commands:${NC}"
    show_code "# Login (use your cluster URL)
oc login https://api.cluster.example.com:6443

# Create project
oc new-project test-project

# List resources
oc get pods
oc get all

# View context
oc whoami
oc project

# Explore
oc api-resources
oc explain pod"

    echo ""
    echo -e "${YELLOW}For learning without a cluster:${NC}"
    echo "Consider using:"
    echo "  • Minishift (local OpenShift 3.x)"
    echo "  • CodeReady Containers (local OpenShift 4.x)"
    echo "  • OpenShift Sandbox (free online playground)"
    echo ""

    wait_for_user
}

graded_assessment() {
    clear
    print_header "Graded Assessment" "$MAGENTA"

    init_grading
    start_exercise "OpenShift CLI Assessment"

    local test_dir="/tmp/openshift-test"
    rm -rf "$test_dir"
    mkdir -p "$test_dir"
    cd "$test_dir"

    echo -e "${BOLD}Tasks to complete in $test_dir:${NC}"
    echo ""
    echo "1. Create a YAML file 'pod.yaml' defining a simple pod:"
    echo "   - Name: test-pod"
    echo "   - Container name: nginx"
    echo "   - Image: nginx:latest"
    echo "2. Create a file 'commands.txt' with oc commands to:"
    echo "   - Create a project named 'myapp'"
    echo "   - Apply the pod.yaml"
    echo "   - List all pods"
    echo "   - Get pod details"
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

    test_file_exists "$test_dir/pod.yaml" "Created pod.yaml"
    test_file_contains "$test_dir/pod.yaml" "test-pod" "pod.yaml contains pod name"
    test_file_contains "$test_dir/pod.yaml" "nginx" "pod.yaml contains nginx container"
    test_file_contains "$test_dir/pod.yaml" "kind.*Pod" "pod.yaml has Pod kind"

    test_file_exists "$test_dir/commands.txt" "Created commands.txt"
    test_file_contains "$test_dir/commands.txt" "new-project\\|create.*project" "commands.txt has project creation"
    test_file_contains "$test_dir/commands.txt" "apply\\|create" "commands.txt has apply/create command"
    test_file_contains "$test_dir/commands.txt" "get.*pod" "commands.txt has get pods command"

    end_exercise

    echo ""
    wait_for_user
}

main
