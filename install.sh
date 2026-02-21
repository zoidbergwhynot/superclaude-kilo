#!/bin/bash
################################################################################
# SuperClaude to Kilo Installer
#
# Installs SuperClaude agents, commands, skills, and rules to Kilo (OpenCode).
#
# Usage:
#   ./install.sh            # Interactive installation
#   ./install.sh --yes      # Non-interactive (auto-yes to prompts)
#   ./install.sh --help     # Show help message
#
################################################################################

set -e

# Color codes
readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[1;33m'
readonly BLUE='\033[0;34m'
readonly CYAN='\033[0;36m'
readonly NC='\033[0m'

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Installation options
AUTO_YES=false

# Target directories
OPENCODE_CONFIG="${HOME}/.config/opencode"

################################################################################
# Helper Functions
################################################################################

print_header() {
    printf "%b\n" "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    printf "%b\n" "${CYAN}$1${NC}"
    printf "%b\n" "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

print_success() {
    printf "%b\n" "${GREEN}✅ $1${NC}"
}

print_error() {
    printf "%b\n" "${RED}❌ $1${NC}"
}

print_warning() {
    printf "%b\n" "${YELLOW}⚠️  $1${NC}"
}

print_info() {
    printf "%b\n" "${BLUE}ℹ️  $1${NC}"
}

print_step() {
    printf "%b\n" "${CYAN}🔹 $1${NC}"
}

confirm() {
    if [ "$AUTO_YES" = true ]; then
        return 0
    fi

    local prompt="$1"
    local default="${2:-y}"

    if [ "$default" = "y" ]; then
        prompt="$prompt [Y/n]: "
    else
        prompt="$prompt [y/N]: "
    fi

    read -p "$prompt" -r response
    response=${response:-$default}

    if [[ "$response" =~ ^[Yy]$ ]]; then
        return 0
    else
        return 1
    fi
}

################################################################################
# Installation Functions
################################################################################

create_directories() {
    print_step "Creating OpenCode configuration directories..."
    
    mkdir -p "${OPENCODE_CONFIG}/agents"
    mkdir -p "${OPENCODE_CONFIG}/commands"
    mkdir -p "${OPENCODE_CONFIG}/skills"
    
    print_success "Directories created"
}

install_agents() {
    print_step "Installing agents..."
    
    local agents_dir="${SCRIPT_DIR}/agents"
    local count=0
    
    if [ -d "$agents_dir" ]; then
        for agent_file in "${agents_dir}"/*.md; do
            if [ -f "$agent_file" ]; then
                cp "$agent_file" "${OPENCODE_CONFIG}/agents/"
                ((count++))
            fi
        done
        print_success "Installed ${count} agents to ${OPENCODE_CONFIG}/agents/"
    else
        print_error "Agents directory not found: ${agents_dir}"
    fi
}

install_commands() {
    print_step "Installing commands..."
    
    local commands_dir="${SCRIPT_DIR}/commands"
    local count=0
    
    if [ -d "$commands_dir" ]; then
        for cmd_file in "${commands_dir}"/*.md; do
            if [ -f "$cmd_file" ]; then
                cp "$cmd_file" "${OPENCODE_CONFIG}/commands/"
                ((count++))
            fi
        done
        print_success "Installed ${count} commands to ${OPENCODE_CONFIG}/commands/"
    else
        print_error "Commands directory not found: ${commands_dir}"
    fi
}

install_skills() {
    print_step "Installing skills..."
    
    local skills_dir="${SCRIPT_DIR}/skills"
    local count=0
    
    if [ -d "$skills_dir" ]; then
        for skill_dir in "${skills_dir}"/*; do
            if [ -d "$skill_dir" ]; then
                local skill_name=$(basename "$skill_dir")
                mkdir -p "${OPENCODE_CONFIG}/skills/${skill_name}"
                cp -r "${skill_dir}"/* "${OPENCODE_CONFIG}/skills/${skill_name}/"
                ((count++))
            fi
        done
        print_success "Installed ${count} skills to ${OPENCODE_CONFIG}/skills/"
    else
        print_warning "Skills directory not found: ${skills_dir}"
    fi
}

install_rules() {
    print_step "Installing global rules..."
    
    local rules_file="${SCRIPT_DIR}/AGENTS.md"
    
    if [ -f "$rules_file" ]; then
        # Check if AGENTS.md already exists
        if [ -f "${OPENCODE_CONFIG}/AGENTS.md" ]; then
            if confirm "AGENTS.md already exists. Overwrite?" "n"; then
                cp "$rules_file" "${OPENCODE_CONFIG}/AGENTS.md"
                print_success "Installed AGENTS.md to ${OPENCODE_CONFIG}/"
            else
                print_info "Skipped AGENTS.md (existing file preserved)"
            fi
        else
            cp "$rules_file" "${OPENCODE_CONFIG}/AGENTS.md"
            print_success "Installed AGENTS.md to ${OPENCODE_CONFIG}/"
        fi
    else
        print_error "AGENTS.md not found: ${rules_file}"
    fi
}

verify_installation() {
    print_step "Verifying installation..."
    
    local agents_count=$(find "${OPENCODE_CONFIG}/agents" -name "*.md" 2>/dev/null | wc -l)
    local commands_count=$(find "${OPENCODE_CONFIG}/commands" -name "*.md" 2>/dev/null | wc -l)
    local skills_count=$(find "${OPENCODE_CONFIG}/skills" -name "SKILL.md" 2>/dev/null | wc -l)
    local rules_exists="no"
    
    if [ -f "${OPENCODE_CONFIG}/AGENTS.md" ]; then
        rules_exists="yes"
    fi
    
    echo ""
    print_info "Installation Summary:"
    echo "   Agents:    ${agents_count} files"
    echo "   Commands:  ${commands_count} files"
    echo "   Skills:    ${skills_count} files"
    echo "   AGENTS.md: ${rules_exists}"
    echo ""
    echo "   Config directory: ${OPENCODE_CONFIG}"
}

show_help() {
    cat << EOF
SuperClaude to Kilo Installer

Installs SuperClaude agents, commands, skills, and rules to Kilo (OpenCode fork).

Usage:
    ./install.sh [OPTIONS]

Options:
    --yes       Non-interactive mode (auto-yes to all prompts)
    --help      Show this help message

Description:
    Installs the following to ~/.config/opencode/:
    - agents/       - Specialized AI agents (27 total)
    - commands/     - Slash commands (30 total)
    - skills/       - Reusable skill definitions
    - AGENTS.md     - Global rules and principles

Requirements:
    - Kilo CLI (or OpenCode) installed

Examples:
    ./install.sh              # Interactive installation
    ./install.sh --yes        # Non-interactive installation

For more information:
    https://github.com/SuperClaude-Org/SuperClaude_Framework
EOF
    exit 0
}

parse_args() {
    while [[ $# -gt 0 ]]; do
        case $1 in
            --yes|-y)
                AUTO_YES=true
                shift
                ;;
            --help|-h)
                show_help
                ;;
            *)
                print_error "Unknown option: $1"
                echo "Run './install.sh --help' for usage information"
                exit 1
                ;;
        esac
    done
}

main() {
    # Parse command line arguments
    parse_args "$@"

    # Print header
    clear
    print_header "🚀 SuperClaude to Kilo Installer"
    echo ""
    print_info "This script installs SuperClaude components to Kilo (OpenCode)"
    print_info "Target directory: ${OPENCODE_CONFIG}"
    echo ""

    if [ "$AUTO_YES" != true ]; then
        if ! confirm "Continue with installation?"; then
            print_info "Installation cancelled"
            exit 0
        fi
        echo ""
    fi

    # Create directories
    print_header "📁 Phase 1: Creating Directories"
    create_directories
    echo ""

    # Install agents
    print_header "🤖 Phase 2: Installing Agents"
    install_agents
    echo ""

    # Install commands
    print_header "⚡ Phase 3: Installing Commands"
    install_commands
    echo ""

    # Install skills
    print_header "🧠 Phase 4: Installing Skills"
    install_skills
    echo ""

    # Install rules
    print_header "📋 Phase 5: Installing Rules"
    install_rules
    echo ""

    # Verify installation
    print_header "✅ Phase 6: Verification"
    verify_installation
    echo ""

    # Final message
    print_header "🎉 Installation Complete!"
    echo ""
    print_success "SuperClaude is now installed for Kilo!"
    echo ""
    print_info "Available Commands (type / in Kilo):"
    echo "   /sc-analyze      - Multi-domain code analysis"
    echo "   /sc-implement    - Feature implementation"
    echo "   /sc-test         - Run tests with coverage"
    echo "   /sc-brainstorm   - Creative exploration"
    echo "   /sc-research     - Deep research workflows"
    echo "   /sc-troubleshoot - Root cause analysis"
    echo "   ... and 24 more"
    echo ""
    print_info "Available Agents (use @ mention):"
    echo "   @sc-backend-architect   - Backend system design"
    echo "   @sc-security-engineer   - Security analysis"
    echo "   @sc-frontend-architect  - Frontend development"
    echo "   @sc-devops-architect    - Infrastructure automation"
    echo "   ... and 23 more"
    echo ""
    print_info "Primary Agents (press Tab to switch):"
    echo "   orchestrate      - Tool coordination & parallel execution"
    echo "   brainstorm       - Creative exploration"
    echo "   task-manage      - Task organization"
    echo "   deep-research    - Research workflows"
    echo ""
    print_success "Happy coding with SuperClaude for Kilo! 🚀"
    echo ""
}

# Run main function
main "$@"
