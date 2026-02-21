# SuperClaude for Kilo

A port of the [SuperClaude Framework](https://github.com/SuperClaude-Org/SuperClaude_Framework) for [Kilo](https://kilo.ai) (OpenCode fork).

## What's Included

### Agents (26 total)

**Primary Agents** (press Tab to switch):
| Agent | Description |
|-------|-------------|
| sc-orchestrate | Intelligent tool selection and parallel execution |
| sc-brainstorm | Creative exploration and requirements discovery |
| sc-task-manage | Task organization with memory |
| sc-deep-research | Research workflows |
| sc-token-efficient | Compressed communication mode |
| sc-introspect | Transparent reasoning |
| sc-business-panel | Business analysis |

**Subagents** (use @mention):
| Agent | Description |
|-------|-------------|
| sc-backend-architect | Backend system design, APIs, databases |
| sc-frontend-architect | Frontend development, UI components |
| sc-security-engineer | Security audits, vulnerability assessment |
| sc-devops-architect | CI/CD, infrastructure automation |
| sc-quality-engineer | Testing, QA, code quality |
| sc-performance-engineer | Performance optimization |
| sc-refactoring-expert | Code refactoring and cleanup |
| sc-root-cause-analyst | Problem diagnosis |
| sc-requirements-analyst | Requirements gathering |
| sc-technical-writer | Documentation |
| sc-python-expert | Python development |
| sc-socratic-mentor | Teaching and learning |
| sc-pm-agent | Project management, documentation |
| sc-repo-index | Repository indexing |
| sc-deep-research-agent | Deep research |
| sc-learning-guide | Educational guidance |
| sc-self-review | Code review |
| sc-system-architect | System design |

### Commands (30 total)

| Command | Description |
|---------|-------------|
| /sc-analyze | Multi-domain code analysis |
| /sc-implement | Feature implementation |
| /sc-test | Run tests with coverage |
| /sc-brainstorm | Requirements discovery |
| /sc-research | Deep research workflows |
| /sc-troubleshoot | Root cause analysis |
| /sc-build | Build and compile |
| /sc-design | System design |
| /sc-document | Documentation generation |
| /sc-improve | Code improvement |
| /sc-cleanup | Code cleanup |
| /sc-explain | Code explanation |
| /sc-estimate | Effort estimation |
| /sc-git | Git workflows |
| /sc-workflow | Workflow planning |
| /sc-task | Task management |
| /sc-spawn | Multi-agent spawning |
| /sc-reflect | Session reflection |
| /sc-save | Session persistence |
| /sc-load | Context loading |
| /sc-index | Codebase indexing |
| /sc-recommend | Tool/library recommendations |
| /sc-spec-panel | Specification review |
| /sc-pm | PM agent activation |
| /sc-agent | Agent management |
| /sc-business-panel | Business analysis |
| /sc-select-tool | Tool selection guide |
| /sc-sc | SuperClaude overview |
| /sc-help | Command listing |
| /sc-index-repo | Repository indexing |

### Skills

- **confidence-check**: Pre-implementation confidence assessment (≥90% required)

### Rules (AGENTS.md)

Global rules covering:
- Workflow patterns
- Implementation completeness
- Scope discipline
- Git workflow
- Professional honesty
- File organization
- Quality philosophy

## Installation

### Quick Install

```bash
./install.sh
```

### Manual Install

Copy files to `~/.config/kilo/`:

```bash
# Agents
cp -r agents/* ~/.config/kilo/agents/

# Commands
cp -r commands/* ~/.config/kilo/commands/

# Skills
cp -r skills/* ~/.config/kilo/skills/

# Rules
cp AGENTS.md ~/.config/kilo/AGENTS.md
```

## Usage

### Switch Primary Agents
Press **Tab** in Kilo to cycle between primary agents (sc-orchestrate, sc-brainstorm, sc-task-manage, etc.)

### Invoke Subagents
Use @mention to invoke specialist agents:
```
@sc-security-engineer review the authentication code
@sc-backend-architect design the API for user management
```

### Run Commands
Type `/` followed by the command name:
```
/sc-analyze src/ --focus security
/sc-implement user profile component
/sc-test --coverage
```

## Naming Convention

All SuperClaude commands and agents are prefixed with `sc-` for easy discovery:
- Commands: `/sc-analyze`, `/sc-implement`, `/sc-test`, etc.
- Agents: `@sc-backend-architect`, `@sc-security-engineer`, etc.

This makes it easy to find SuperClaude-specific functionality when typing `/` or `@` in Kilo.

## Source

Converted from [SuperClaude Framework](https://github.com/SuperClaude-Org/SuperClaude_Framework)

## License

Same as SuperClaude Framework
