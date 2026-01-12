#!/usr/bin/env bash
#
# Initialize Huntley Methodology in a Project
# Sets up the specs-driven Ralph loop structure
#
# Usage: ./scripts/init-huntley.sh [target-directory]
#

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

TARGET="${1:-.}"

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║${NC}      ${GREEN}Initialize Huntley Methodology Structure${NC}             ${BLUE}║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${YELLOW}Target:${NC} $TARGET"
echo ""

# Get script directory to find templates
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RALPH_DIR="$(dirname "$SCRIPT_DIR")"

# Create directory structure
echo -e "${GREEN}Creating directory structure...${NC}"
mkdir -p "$TARGET/specs/templates"
mkdir -p "$TARGET/specs/plans"
mkdir -p "$TARGET/.claude"
mkdir -p "$TARGET/.agent/prompts"
mkdir -p "$TARGET/.agent/checkpoints"
mkdir -p "$TARGET/.agent/metrics"

# Copy templates
echo -e "${GREEN}Copying templates...${NC}"

if [[ -f "$RALPH_DIR/specs/templates/SPEC_TEMPLATE.md" ]]; then
    cp "$RALPH_DIR/specs/templates/SPEC_TEMPLATE.md" "$TARGET/specs/templates/"
fi

if [[ -f "$RALPH_DIR/specs/templates/IMPLEMENTATION_PLAN_TEMPLATE.md" ]]; then
    cp "$RALPH_DIR/specs/templates/IMPLEMENTATION_PLAN_TEMPLATE.md" "$TARGET/specs/templates/"
fi

# Copy core files if they don't exist
if [[ ! -f "$TARGET/specs/readme.md" ]]; then
    echo -e "${GREEN}Creating specs/readme.md (the Pin)...${NC}"
    cp "$RALPH_DIR/specs/readme.md" "$TARGET/specs/"
fi

if [[ ! -f "$TARGET/specs/IMPLEMENTATION_PLAN.md" ]]; then
    echo -e "${GREEN}Creating specs/IMPLEMENTATION_PLAN.md...${NC}"
    cp "$RALPH_DIR/specs/IMPLEMENTATION_PLAN.md" "$TARGET/specs/"
fi

if [[ ! -f "$TARGET/PROMPT.md" ]]; then
    echo -e "${GREEN}Creating PROMPT.md...${NC}"
    cp "$RALPH_DIR/PROMPT.md" "$TARGET/"
fi

if [[ ! -f "$TARGET/AGENTS.md" ]]; then
    echo -e "${GREEN}Creating AGENTS.md...${NC}"
    cat > "$TARGET/AGENTS.md" <<'AGENTS_EOF'
# Agent Patterns & Learnings

> This file accumulates knowledge across Ralph loop iterations.

## How to Use This File

1. **Read First**: Check for relevant patterns before implementing
2. **Follow Patterns**: Consistency over perfection
3. **Add Learnings**: Document discoveries for future iterations

---

## Codebase Patterns

### File Organization
```
[Document your project structure]
```

### Naming Conventions
- **Files**:
- **Functions**:
- **Variables**:

---

## Build & Test Commands

```bash
# Build
[your build command]

# Test
[your test command]

# Lint
[your lint command]
```

---

## Iteration Learnings

> Add entries as you discover things. Most recent at top.

<!--
### [Date] - Iteration [N]
**Discovery**: [What was learned]
**Files**: [Relevant files]
-->
AGENTS_EOF
fi

# Copy scripts
echo -e "${GREEN}Setting up scripts...${NC}"
mkdir -p "$TARGET/scripts"

if [[ -f "$RALPH_DIR/scripts/start-ralph.sh" ]]; then
    cp "$RALPH_DIR/scripts/start-ralph.sh" "$TARGET/scripts/"
    chmod +x "$TARGET/scripts/start-ralph.sh"
fi

if [[ -f "$RALPH_DIR/scripts/clarify.sh" ]]; then
    cp "$RALPH_DIR/scripts/clarify.sh" "$TARGET/scripts/"
    chmod +x "$TARGET/scripts/clarify.sh"
fi

if [[ -f "$RALPH_DIR/scripts/plan.sh" ]]; then
    cp "$RALPH_DIR/scripts/plan.sh" "$TARGET/scripts/"
    chmod +x "$TARGET/scripts/plan.sh"
fi

# Initialize git if not present
if [[ ! -d "$TARGET/.git" ]]; then
    echo -e "${YELLOW}Initializing git repository...${NC}"
    cd "$TARGET" && git init && cd -
fi

echo ""
echo -e "${GREEN}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║                  Setup Complete!                           ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo "Structure created:"
echo ""
echo "  $TARGET/"
echo "  ├── specs/"
echo "  │   ├── readme.md              # The 'Pin' - lookup table"
echo "  │   ├── IMPLEMENTATION_PLAN.md # Active task tracking"
echo "  │   ├── templates/             # Spec templates"
echo "  │   └── plans/                 # Feature plans"
echo "  ├── PROMPT.md                  # Ralph loop instructions"
echo "  ├── AGENTS.md                  # Patterns & learnings"
echo "  ├── scripts/"
echo "  │   ├── clarify.sh             # Phase 1: Requirements"
echo "  │   ├── plan.sh                # Phase 2: Planning"
echo "  │   └── start-ralph.sh         # Phase 3: Execution"
echo "  └── .claude/                   # Session files"
echo ""
echo "Next steps:"
echo ""
echo "  1. Edit specs/readme.md with your project details"
echo "  2. Run ./scripts/clarify.sh <feature> to discover requirements"
echo "  3. Run ./scripts/plan.sh specs/<feature>.md to create a plan"
echo "  4. Run ./scripts/start-ralph.sh to execute the loop"
echo ""
