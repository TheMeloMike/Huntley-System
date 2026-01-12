# Agent Patterns & Learnings

> This file accumulates knowledge across Ralph loop iterations. When you discover
> something important about this codebase, add it here so future iterations benefit.

## How to Use This File

1. **Read First**: Before implementing, check if there's a relevant pattern here
2. **Follow Patterns**: Consistency is more important than perfection
3. **Add Learnings**: When you discover something, document it
4. **Be Specific**: Include file paths, code examples, and gotchas

---

## Virtual Environment

- Use the project `.venv` for running Python commands and tests.
- If it does not exist, create it with `uv venv` from the repo root.
- Activate it before running commands: `source .venv/bin/activate`.
- When done, exit the environment with `deactivate`.

---

## Codebase Patterns

### File Organization
```
ralph-system/
├── src/ralph_orchestrator/     # Main Python package
│   ├── adapters/               # AI agent adapters (claude, kiro, gemini, etc.)
│   ├── output/                 # Output formatting
│   ├── orchestrator.py         # Core loop logic
│   └── main.py                 # Configuration and CLI
├── specs/                      # Specifications and plans (Huntley methodology)
│   ├── readme.md               # The "Pin" - lookup table
│   ├── IMPLEMENTATION_PLAN.md  # Active task tracking
│   └── templates/              # Spec and plan templates
├── tests/                      # Test suite (920+ tests)
├── docs/                       # Documentation
├── PROMPT.md                   # Ralph loop prompt
└── ralph.yml                   # Configuration
```

### Naming Conventions
- **Files**: snake_case.py for Python
- **Functions**: snake_case
- **Classes**: PascalCase
- **Variables**: snake_case
- **Constants**: UPPER_SNAKE_CASE

### Code Style
- Python 3.8+ compatible
- Type hints required
- Docstrings for public functions
- Async-first design

---

## Common Patterns

### Error Handling
```python
# Use logging, not print
import logging
logger = logging.getLogger('ralph.module')

try:
    result = await operation()
except SpecificError as e:
    logger.error(f"Operation failed: {e}")
    raise
```

### Adapter Pattern
```python
# All adapters inherit from ToolAdapter
from .adapters.base import ToolAdapter

class MyAdapter(ToolAdapter):
    name = "myadapter"

    async def execute(self, prompt: str) -> tuple[bool, str]:
        # Implementation
        pass
```

### Testing
```python
# Use pytest with async support
import pytest

@pytest.mark.asyncio
async def test_something():
    result = await my_async_function()
    assert result == expected
```

---

## Gotchas & Warnings

### Known Issues
| Issue | Workaround | Files Affected |
|-------|------------|----------------|
| Context rot in long sessions | Use Ralph loop with fresh context | All |
| Compaction loses details | Keep iterations small, one task each | PROMPT.md |

### Things to Avoid
- Don't use `print()` for logging - use the logger
- Don't block the event loop - use async operations
- Don't commit without running tests first
- Don't modify multiple features in one iteration

### Edge Cases
- Empty prompt files cause validation errors
- Missing git repo breaks checkpointing

---

## Build & Test Commands

### Build
```bash
uv sync                    # Install dependencies
```

### Test
```bash
uv run pytest -v           # Run all tests
uv run pytest -v -k "test_name"  # Run specific test
uv run pytest --cov=ralph_orchestrator  # With coverage
```

### Lint
```bash
uv run ruff check .        # If ruff is configured
```

### Type Check
```bash
uv run mypy src/           # If mypy is configured
```

---

## Environment Setup

### Required Tools
- Python 3.8+
- uv (package manager)
- git
- At least one AI CLI: claude, kiro, gemini

### Environment Variables
| Variable | Purpose | Example |
|----------|---------|---------|
| ANTHROPIC_API_KEY | Claude API access | sk-ant-... |

### Local Development
```bash
git clone <repo>
cd ralph-system
uv venv
source .venv/bin/activate
uv sync
ralph init
```

---

## Ralph Methodology

### The Loop
```bash
while true; do
  cat PROMPT.md | claude --dangerously-skip-permissions
done
```

### Key Principles
1. **One task per iteration** - Prevents context bloat
2. **State on disk** - Files survive context resets
3. **Fresh context** - Each loop starts clean
4. **Backpressure** - Tests/lint gate commits

### File Roles
| File | Role | Update Frequency |
|------|------|------------------|
| specs/readme.md | The "Pin" - grounds AI in codebase | When adding features |
| specs/IMPLEMENTATION_PLAN.md | Task tracking | Every iteration |
| AGENTS.md | Patterns & learnings | When discovering patterns |
| PROMPT.md | Loop instructions | Rarely |

---

## Iteration Learnings

> Add entries here as you discover things. Most recent at top.

<!--
### [Date] - Iteration [N]
**Discovery**: [What was learned]
**Context**: [Why this matters]
**Example**:
```
[Code or command example]
```
**Files**: [Relevant files]
-->

---

## Architecture Decisions

| Decision | Rationale | Date |
|----------|-----------|------|
| Async-first design | Non-blocking I/O for better performance | 2025 |
| Multiple adapter support | Flexibility across AI providers | 2025 |
| Git checkpointing | Recovery and history tracking | 2025 |
| Specs-driven development | Huntley methodology for better outcomes | 2025 |

---

## Quick Reference

### Most Used Commands
1. `ralph run` - Start the orchestrator
2. `ralph init` - Initialize a new project
3. `ralph status` - Check current status
4. `uv run pytest -v` - Run tests

### Key Files to Read First
1. `specs/readme.md` - Understand the codebase
2. `specs/IMPLEMENTATION_PLAN.md` - See what needs doing
3. `AGENTS.md` (this file) - Learn patterns
4. `PROMPT.md` - Understand the loop workflow
