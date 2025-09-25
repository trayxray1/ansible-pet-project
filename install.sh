#!/bin/bash

# Ansible Pet Project - Installation Script
# This script sets up the Ansible environment for the project

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running on supported OS
check_os() {
    print_status "Checking operating system..."
    
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        if command -v apt-get &> /dev/null; then
            OS="ubuntu"
            print_success "Ubuntu/Debian detected"
        elif command -v yum &> /dev/null; then
            OS="centos"
            print_success "CentOS/RHEL detected"
        else
            print_error "Unsupported Linux distribution"
            exit 1
        fi
    else
        print_error "Unsupported operating system: $OSTYPE"
        exit 1
    fi
}

# Install system dependencies
install_dependencies() {
    print_status "Installing system dependencies..."
    
    if [[ "$OS" == "ubuntu" ]]; then
        sudo apt update
        sudo apt install -y python3 python3-pip python3-venv python3-dev git curl wget
    elif [[ "$OS" == "centos" ]]; then
        sudo yum update -y
        sudo yum install -y python3 python3-pip python3-devel git curl wget
    fi
    
    print_success "System dependencies installed"
}

# Create virtual environment
setup_venv() {
    print_status "Setting up Python virtual environment..."
    
    if [[ -d "ansible-env" ]]; then
        print_warning "Virtual environment already exists, removing..."
        rm -rf ansible-env
    fi
    
    python3 -m venv ansible-env
    source ansible-env/bin/activate
    
    print_success "Virtual environment created"
}

# Install Python dependencies
install_python_deps() {
    print_status "Installing Python dependencies..."
    
    source ansible-env/bin/activate
    pip install --upgrade pip
    pip install -r requirements.txt
    
    print_success "Python dependencies installed"
}

# Setup SSH keys
setup_ssh() {
    print_status "Setting up SSH keys..."
    
    if [[ ! -f ~/.ssh/id_rsa ]]; then
        print_status "Generating SSH key..."
        ssh-keygen -t rsa -b 4096 -C "ansible@yourdomain.com" -f ~/.ssh/id_rsa -N ""
        print_success "SSH key generated"
    else
        print_warning "SSH key already exists"
    fi
    
    print_status "Your public SSH key:"
    cat ~/.ssh/id_rsa.pub
    echo ""
    print_warning "Copy this key to your target servers using: ssh-copy-id user@server"
}

# Validate installation
validate_installation() {
    print_status "Validating installation..."
    
    source ansible-env/bin/activate
    
    # Check Ansible version
    ansible_version=$(ansible --version | head -n1)
    print_success "Ansible installed: $ansible_version"
    
    # Check playbook syntax
    if ansible-playbook --syntax-check site.yml > /dev/null 2>&1; then
        print_success "Playbook syntax is valid"
    else
        print_error "Playbook syntax check failed"
        exit 1
    fi
    
    print_success "Installation validation completed"
}

# Main installation function
main() {
    echo "🚀 Ansible Pet Project - Installation Script"
    echo "=============================================="
    echo ""
    
    check_os
    install_dependencies
    setup_venv
    install_python_deps
    setup_ssh
    validate_installation
    
    echo ""
    echo "�� Installation completed successfully!"
    echo ""
    echo "Next steps:"
    echo "1. Update inventory/hosts with your server IPs"
    echo "2. Copy your SSH key to target servers:"
    echo "   ssh-copy-id ubuntu@your-server-ip"
    echo "3. Test connection: ./scripts/test-connection.sh"
    echo "4. Deploy: ./scripts/deploy.sh"
    echo ""
    echo "To activate the virtual environment:"
    echo "source ansible-env/bin/activate"
    echo ""
    print_success "Happy automating! ��"
}

# Run main function
main "$@"
