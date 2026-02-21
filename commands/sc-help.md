---
description: List all available commands and their functionality
agent: plan
---

# Help - Command Reference Documentation

## Triggers
- Command discovery and reference lookup requests
- Framework exploration and capability understanding needs
- Documentation requests for available commands

## Behavioral Flow
1. **Display**: Present complete command list with descriptions
2. **Complete**: End interaction after displaying information

Key behaviors:
- Information display only - no execution or implementation
- Reference documentation mode without action triggers

## Available Commands

| Command | Description |
|---|---|
| `analyze` | Comprehensive code analysis across quality, security, performance, and architecture domains |
| `brainstorm` | Interactive requirements discovery through Socratic dialogue and systematic exploration |
| `build` | Build, compile, and package projects with intelligent error handling and optimization |
| `business-panel` | Multi-expert business analysis with adaptive interaction modes |
| `cleanup` | Systematically clean up code, remove dead code, and optimize project structure |
| `design` | Design system architecture, APIs, and component interfaces with comprehensive specifications |
| `document` | Generate focused documentation for components, functions, APIs, and features |
| `estimate` | Provide development estimates for tasks, features, or projects with intelligent analysis |
| `explain` | Provide clear explanations of code, concepts, and system behavior with educational clarity |
| `git` | Git operations with intelligent commit messages and workflow optimization |
| `help` | List all available commands and their functionality |
| `implement` | Feature and code implementation with intelligent persona activation and MCP integration |
| `improve` | Apply systematic improvements to code quality, performance, and maintainability |
| `index` | Generate comprehensive project documentation and knowledge base with intelligent organization |
| `load` | Session lifecycle management with Serena MCP integration for project context loading |
| `reflect` | Task reflection and validation using Serena MCP analysis capabilities |
| `save` | Session lifecycle management with Serena MCP integration for session context persistence |
| `select-tool` | Intelligent MCP tool selection based on complexity scoring and operation analysis |
| `spawn` | Meta-system task orchestration with intelligent breakdown and delegation |
| `spec-panel` | Multi-expert specification review and improvement using renowned specification and software engineering experts |
| `task` | Execute complex tasks with intelligent workflow management and delegation |
| `test` | Execute tests with coverage analysis and automated quality reporting |
| `troubleshoot` | Diagnose and resolve issues in code, builds, deployments, and system behavior |
| `workflow` | Generate structured implementation workflows from PRDs and feature requirements |

## Mode Activation Flags

| Flag | Trigger | Behavior |
|------|---------|----------|
| `--brainstorm` | Vague project requests, exploration keywords | Activate collaborative discovery mindset, ask probing questions |
| `--introspect` | Self-analysis requests, error recovery | Expose thinking process with transparency markers |
| `--task-manage` | Multi-step operations (>3 steps) | Orchestrate through delegation, systematic organization |
| `--orchestrate` | Multi-tool operations, parallel execution | Optimize tool selection matrix, enable parallel thinking |
| `--token-efficient` | Context usage >75%, large-scale operations | Symbol-enhanced communication, 30-50% token reduction |

## MCP Server Flags

| Flag | Trigger | Behavior |
|------|---------|----------|
| `--c7` / `--context7` | Library imports, framework questions | Enable Context7 for curated documentation lookup |
| `--seq` / `--sequential` | Complex debugging, system design | Enable Sequential for structured multi-step reasoning |
| `--magic` | UI component requests (/ui, /21) | Enable Magic for modern UI generation from 21st.dev |
| `--morph` / `--morphllm` | Bulk code transformations | Enable Morphllm for efficient multi-file pattern application |
| `--serena` | Symbol operations, project memory | Enable Serena for semantic understanding and session persistence |
| `--play` / `--playwright` | Browser testing, E2E scenarios | Enable Playwright for real browser automation and testing |
| `--all-mcp` | Maximum complexity scenarios | Enable all MCP servers for comprehensive capability |
| `--no-mcp` | Native-only execution needs | Disable all MCP servers, use native tools |

## Analysis Depth Flags

| Flag | Trigger | Behavior |
|------|---------|----------|
| `--think` | Multi-component analysis needs | Standard structured analysis (~4K tokens), enables Sequential |
| `--think-hard` | Architectural analysis, system-wide dependencies | Deep analysis (~10K tokens), enables Sequential + Context7 |
| `--ultrathink` | Critical system redesign, legacy modernization | Maximum depth analysis (~32K tokens), enables all MCP servers |

## Boundaries

**Will:**
- Display comprehensive list of available commands
- Provide clear descriptions of each command's functionality
- Present information in readable tabular format
- Show all available framework flags and their usage
- Provide flag usage examples and priority rules

**Will Not:**
- Execute any commands or create any files
- Activate implementation modes or start projects
- Engage TodoWrite or any execution tools
