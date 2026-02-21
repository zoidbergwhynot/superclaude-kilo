---
description: Ultra-intelligent command recommendation engine - recommends the most suitable commands for any user input
agent: plan
---

# Recommend - Intelligent Command Recommender

## Purpose
Ultra-intelligent command recommendation engine - recommends the most suitable commands for any user input

## Usage
```
recommend $ARGUMENTS --options [flags]
```

## Multi-language Support

### Language Detection and Translation System

```yaml
language_mapping:
  turkish_keywords:
    machine_learning: ["machine learning", "ml", "artificial intelligence", "ai"]
    website: ["website", "web site", "site", "page"]
    application: ["app", "application", "program", "software"]
    error: ["error", "bug", "issue", "problem"]
    performance: ["performance", "speed", "fast", "optimization"]
    new: ["new", "create", "build", "start", "develop"]
    analysis: ["analyze", "analysis", "examine", "research"]

  english_keywords:
    machine learning: ["machine learning", "artificial intelligence", "ml", "ai"]
    website: ["website", "site", "page", "web application"]
    performance: ["performance", "speed", "optimization", "speed"]
    error: ["error", "issue", "bug", "problem"]

  universal_patterns:
    question_words: ["how", "what", "why", "which"]
    action_words: ["do", "create", "build", "develop"]
    help_words: ["help", "suggest", "recommend", "learn"]
```

## Integrated Recommendation Engine

### Keyword Extraction and Persona Matching
```yaml
keyword_extraction:
  pattern_matching:
    # Machine Learning
    - "machine learning|ml|ai|artificial intelligence" → ml_category + --persona-analyzer
    - "data|database|sql" → data_category + --persona-backend
    - "model|algorithm|prediction|classify" → ml_category + --persona-architect

    # Web Development
    - "website|frontend|ui/ux" → web_category + --persona-frontend
    - "react|vue|angular|component" → web_category + --persona-frontend --magic
    - "api|backend|server|microservice" → api_category + --persona-backend

    # Debugging & Performance
    - "error|bug|issue|not working" → debug_category + --persona-analyzer
    - "slow|performance|optimization" → performance_category + --persona-performance
    - "security|auth|vulnerability" → security_category + --persona-security

    # Development
    - "new|create|build|develop|feature" → create_category + --persona-frontend|backend
    - "design|architecture" → design_category + --persona-architect
    - "test|qa|quality|validation" → test_category + --persona-qa

    # Learning
    - "how|learn|explain|tutorial" → learning_category + --persona-mentor
    - "refactor|cleanup|improve|quality" → improve_category + --persona-refactorer
```

## Real Examples

### Example 1: Beginner Level ML Project
```bash
recommend "I'm new, I want to do machine learning"

🎯 Project Analysis: Machine learning - Beginner level
🌍 Language: Detected
📊 Level: Beginner mode + Mentor persona active
🎭 Persona: --persona-mentor + --persona-analyzer

✅ Recommended Flow:
1. analyze --seq --c7 --persona-mentor
   "Research ML goals, data types, and suitable libraries"

2. design --seq --ultrathink --persona-architect
   "Design simple but scalable ML architecture"

3. build --feature --tdd --persona-frontend
   "Create ML pipeline with TDD"

4. test --coverage --e2e --pup --persona-qa
   "Create comprehensive test scenarios"
```

### Example 2: Web Performance Optimization
```bash
recommend "my site is very slow, what should I do?"

🎯 Project Analysis: Web performance optimization - Urgent
📊 Level: Urgent situation + Performance persona
🎭 Persona: --persona-performance + --persona-analyzer

✅ Recommended Flow:
1. analyze --performance --pup --profile --persona-performance
   "Detailed performance analysis and bottleneck detection"

2. troubleshoot --investigate --seq --persona-analyzer
   "Investigate issue with root cause analysis"

3. improve --performance --iterate --persona-performance
   "Data-driven performance improvements"

4. test --coverage --e2e --pup --persona-qa
   "Tests validating improvements"
```

## Available Options

```yaml
available_options:
  --estimate: "Includes time and budget estimation"
  --alternatives: "Provides multiple solution recommendations"
  --stream: "Continuous project tracking mode"
  --community: "Includes community data"
  --language [tr|en|auto]: "Language setting"
  --expertise [beginner|intermediate|expert]: "Level setting"
```

## Boundaries

**Will:**
- Analyze user requests and recommend appropriate commands
- Provide multi-language support and expertise level detection
- Generate comprehensive recommendation flows

**Will Not:**
- Execute commands without user confirmation
- Override user preferences without explicit consent
- Provide recommendations without proper context analysis
