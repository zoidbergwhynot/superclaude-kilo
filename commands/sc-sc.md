---
description: Command dispatcher - Main entry point to access all features
agent: plan
---

# SC - Command Dispatcher

Main command dispatcher for the framework.

## Usage

All commands can be accessed directly:

```
command [args...]
```

## Available Commands

### Research & Analysis
```
research [query]         - Deep web research with parallel search
```

### Repository Management
```
index-repo              - Index repository for context optimization
```

### AI Agents
```
agent [type]            - Launch specialized AI agents
```

### Recommendations
```
recommend [context]     - Get command recommendations
```

### Help
```
help                    - Show all available commands
```

## Examples

### Research
```
research React 18 new features
research LLM agent architectures 2024
research Python async best practices
```

### Index Repository
```
index-repo
```

### Agent
```
agent deep-research
agent self-review
agent repo-index
```

### Recommendations
```
recommend
```

## Quick Reference

| Command | Description | Example |
|---------|-------------|---------|
| `research` | Deep web research | `research topic` |
| `index-repo` | Repository indexing | `index-repo` |
| `agent` | Specialized AI agents | `agent type` |
| `recommend` | Command suggestions | `recommend` |
| `help` | Show help | `help` |

## Features

- **Parallel Execution**: Research runs multiple searches in parallel
- **Evidence-Based**: All findings backed by sources
- **Context-Aware**: Uses repository context when available
- **Token Efficient**: Optimized for minimal token usage

## Help

For help on specific commands:
```
research --help
agent --help
```

Or use the main help command:
```
help
```
