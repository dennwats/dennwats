# Red Hat Certification Training System

An interactive, bash-based training system for Red Hat certifications: RHCSA, RHCE, and OpenShift Administrator.

## Features

- **Three Certification Tracks**: RHCSA, RHCE, and OpenShift
- **Interactive Learning**: Step-by-step tutorials with examples
- **Hands-on Practice**: Real-world exercises to reinforce learning
- **Automated Grading**: Bash-based testing system to evaluate your work
- **Progress Tracking**: Monitor your learning journey
- **Exam Objectives Based**: Aligned with official Red Hat exam objectives

## Quick Start

```bash
cd redhat-training
chmod +x train.sh
./train.sh
```

## System Requirements

- Linux system (RHEL, CentOS, Fedora, Ubuntu, or similar)
- Bash 4.0 or higher
- Basic Linux command-line knowledge
- For RHCE modules: Ansible installed
- For OpenShift modules: Access to an OpenShift cluster (optional for learning)

## Certification Tracks

### RHCSA (Red Hat Certified System Administrator)

Learn essential system administration skills:

1. **Essential Tools & Commands** - Command line basics, I/O redirection, grep, archiving
2. **File Systems & Storage** - File system management, mounting, partitioning
3. **Users & Groups** - User/group management, password policies, sudo
4. **File Permissions & ACLs** - Standard permissions, special bits, ACLs
5. **SELinux Basics** - SELinux modes, contexts, troubleshooting
6. **Networking** - Network configuration, firewall, troubleshooting
7. **LVM & Disk Management** - Logical volume management, disk partitioning
8. **Boot Process & Systemd** - Boot troubleshooting, systemd services
9. **Container Management** - Podman basics, container operations

### RHCE (Red Hat Certified Engineer)

Master automation with Ansible:

1. **Ansible Fundamentals** - Installation, inventory, ad-hoc commands
2. **Ansible Playbooks** - Playbook structure, variables, handlers
3. **Ansible Roles** - Role creation, Galaxy, best practices
4. **Advanced Automation** - Jinja2 templates, filters, conditionals
5. **Ansible Vault & Security** - Encrypting sensitive data
6. **Troubleshooting** - Debugging playbooks, common issues

### OpenShift Administrator

Learn container orchestration with OpenShift:

1. **Introduction & CLI** - Architecture, oc CLI, authentication
2. **Pods & Deployments** - Pod management, deployment strategies
3. **Services & Routes** - Service exposure, routing
4. **Persistent Storage** - PVs, PVCs, storage classes
5. **Security & RBAC** - Security contexts, role-based access
6. **Builds & Images** - BuildConfigs, ImageStreams, S2I
7. **Monitoring & Logging** - Cluster monitoring, log aggregation

## Usage

### Main Menu Navigation

When you run `./train.sh`, you'll see the main menu:

```
================================================
    Red Hat Certification Training System
================================================

Select a certification track:

  1) RHCSA - Red Hat Certified System Administrator
  2) RHCE  - Red Hat Certified Engineer
  3) OpenShift - OpenShift Administrator

  4) View Progress
  5) Reset Progress

  q) Quit
```

### Module Structure

Each module contains:

1. **Learning Objectives** - What you'll learn
2. **Lessons** - Interactive tutorials with examples
3. **Practice Exercises** - Hands-on tasks to practice
4. **Graded Assessment** - Automated testing of your skills

### Grading System

The automated grading system evaluates your work based on:

- File and directory existence
- File contents and configurations
- Permissions and ownership
- Command outputs
- Service status

**Grading Scale:**
- 80-100%: **PASS** - Excellent work!
- 60-79%: **PARTIAL** - Good effort, review failed items
- 0-59%: **FAIL** - Needs improvement, practice more

### Progress Tracking

Your progress is automatically tracked:

```bash
# View your progress
Select option 4 from main menu

# Reset progress
Select option 5 from main menu
```

Progress is stored in `data/progress.json` and includes:
- Module completion status
- Completed module counts per track
- Last activity timestamp

## Directory Structure

```
redhat-training/
├── train.sh                 # Main launcher script
├── lib/                     # Library files
│   ├── utils.sh            # Utility functions
│   ├── grader.sh           # Grading system
│   └── progress.sh         # Progress tracking
├── rhcsa/                   # RHCSA modules
│   └── modules/
│       ├── 01-essential-tools/
│       ├── 02-file-systems/
│       ├── 03-users-groups/
│       ├── 04-permissions/
│       ├── 05-selinux/
│       ├── 06-networking/
│       ├── 07-storage/
│       ├── 08-boot-process/
│       └── 09-containers/
├── rhce/                    # RHCE modules
│   └── modules/
│       ├── 01-ansible-basics/
│       ├── 02-playbooks/
│       ├── 03-roles/
│       ├── 04-advanced-automation/
│       ├── 05-vault-security/
│       └── 06-troubleshooting/
├── openshift/               # OpenShift modules
│   └── modules/
│       ├── 01-introduction/
│       ├── 02-pods-deployments/
│       ├── 03-services-routes/
│       ├── 04-storage/
│       ├── 05-security/
│       ├── 06-builds/
│       └── 07-monitoring/
└── data/                    # Progress data
    └── progress.json
```

## Learning Tips

1. **Follow the Order**: Modules build on each other
2. **Practice Regularly**: Hands-on experience is crucial
3. **Read Error Messages**: They provide valuable feedback
4. **Use Official Docs**: Red Hat documentation is your friend
5. **Set Up a Lab**: Practice in a safe environment
6. **Take Notes**: Document commands and concepts
7. **Review Failed Tests**: Understand why tests failed

## Practice Environment Setup

### For RHCSA/RHCE

Set up a practice environment using:

**VirtualBox/VMware:**
```bash
# Download RHEL or CentOS
# Create virtual machines for practice
```

**Vagrant:**
```bash
vagrant init centos/8
vagrant up
vagrant ssh
```

**Cloud:**
- AWS EC2
- Google Cloud Compute
- Azure VM

### For OpenShift

**Local Development:**
- CodeReady Containers (CRC) - OpenShift 4.x locally
- Minishift - OpenShift 3.x locally

**Online:**
- Red Hat Developer Sandbox (free)
- OpenShift Playground

## Exam Preparation

This training system covers the official exam objectives, but remember:

1. **Read Official Objectives**: Check Red Hat's website for current objectives
2. **Hands-On Practice**: The exams are performance-based
3. **Time Management**: Practice completing tasks within time limits
4. **Documentation**: Learn to use built-in documentation (man pages, --help)
5. **No Internet**: Exams are closed-book with no internet access

## Official Red Hat Resources

- [Red Hat Certification](https://www.redhat.com/en/services/certification)
- [RHCSA Exam (EX200)](https://www.redhat.com/en/services/training/ex200-red-hat-certified-system-administrator-rhcsa-exam)
- [RHCE Exam (EX294)](https://www.redhat.com/en/services/training/ex294-red-hat-certified-engineer-rhce-exam-red-hat-enterprise-linux-8)
- [OpenShift Administrator Exam (EX280)](https://www.redhat.com/en/services/training/ex280-red-hat-certified-specialist-in-openshift-administration-exam)
- [Red Hat Documentation](https://access.redhat.com/documentation)

## Contributing

This is a personal training system. Feel free to:

- Add more modules
- Enhance existing exercises
- Improve grading scripts
- Add new test cases
- Fix bugs

## Troubleshooting

**Permission Denied:**
```bash
chmod +x train.sh
chmod +x lib/*.sh
find . -name "module.sh" -exec chmod +x {} \;
```

**Module Not Found:**
- Check that module.sh exists in the module directory
- Ensure all library files are in lib/

**Grading Issues:**
- Make sure you're in the correct directory
- Check file paths in error messages
- Verify permissions to create files/directories

## License

This training system is created for educational purposes.

Red Hat, RHCSA, RHCE, and OpenShift are trademarks of Red Hat, Inc.

## Author

Dennis Watson - Cloud Engineer

## Feedback

Found issues or have suggestions? Feel free to open an issue or submit improvements!

---

**Good luck with your Red Hat certification journey!** 🎓🔴🎩
