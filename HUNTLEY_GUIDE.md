# The Huntley Methodology: World-Class Autonomous Development

> A comprehensive guide to specs-driven autonomous development using the Ralph Wiggum technique,
> as pioneered by Geoffrey Huntley and implemented in this system.

## Table of Contents

1. [Philosophy](#philosophy)
2. [Core Concepts](#core-concepts)
3. [The Three Phases](#the-three-phases)
4. [Quick Start](#quick-start)
5. [File Reference](#file-reference)
6. [Running the Loop](#running-the-loop)
7. [Best Practices](#best-practices)
8. [Troubleshooting](#troubleshooting)

---

## Philosophy

### The Problem with Traditional AI Coding

Traditional AI coding assistants suffer from:

1. **Context Rot**: Long sessions accumulate context that degrades quality
2. **Compaction Loss**: When context is summarized, critical details are lost
3. **Invention**: Without grounding, AI invents patterns instead of following existing ones
4. **Scope Creep**: AI tends to over-engineer and add unrequested features

### The Huntley Solution

Geoffrey Huntley's methodology addresses these issues through:

1. **Fresh Context Each Iteration**: Each loop starts clean, no accumulated cruft
2. **State on Disk**: All progress tracked in files, survives context resets
3. **The Pin**: A lookup table that grounds AI in YOUR codebase
4. **One Task Per Iteration**: Minimal context usage, maximum focus
5. **Backpressure**: Tests, linting, and builds gate commits

### Key Quote

> "Ralph is very good at making playgrounds, but he comes home bruised because he fell
> off the slide, so one then tunes Ralph by adding a sign next to the slide saying
> 'SLIDE DOWN, DON'T JUMP, LOOK AROUND,' and Ralph is more likely to look and see the sign."

---

## Core Concepts

### The Pin (`specs/readme.md`)

The Pin is a lookup table that:
- Lists all features with multiple keywords/synonyms
- Links to spec files and source code
- Documents architecture and conventions
- **Improves AI search hit rates** through redundant descriptors

When the AI searches for "authentication", it finds the feature because you listed:
`auth, authentication, login, logout, signin, session, JWT, token, credentials`

### The Implementation Plan (`specs/IMPLEMENTATION_PLAN.md`)

The living document that tracks:
- All pending tasks
- Current progress
- Iteration history
- Blockers and decisions

**Critical**: This file is updated EVERY iteration. It's how state persists across fresh contexts.

### AGENTS.md

Accumulated knowledge that teaches future iterations:
- Codebase patterns to follow
- Gotchas to avoid
- Build/test commands
- Learnings from past iterations

### PROMPT.md

The instruction set fed to the AI each iteration:
- Read the Pin (orient)
- Read the Plan (select task)
- Execute one task
- Update state files
- Exit (loop restarts fresh)

---

## The Three Phases

### Phase 1: Clarify (Requirements Discovery)

**Goal**: Understand what needs to be built through AI-assisted interview.

```bash
./scripts/clarify.sh user-authentication
```

The AI interviews you to understand:
- What problem you're solving
- Who the users are
- What the requirements are
- What constraints exist
- What success looks like

**Output**: A draft specification saved to `.claude/clarify-session-*.md`

### Phase 2: Plan (Implementation Planning)

**Goal**: Convert specification into discrete, atomic tasks.

```bash
./scripts/plan.sh specs/user-authentication.md
```

The AI generates:
- Task breakdown by phase
- Each task sized for one iteration
- Dependencies ordered correctly
- Testing and documentation tasks included

**Output**: Implementation plan to copy to `specs/IMPLEMENTATION_PLAN.md`

### Phase 3: Execute (The Ralph Loop)

**Goal**: Autonomously execute tasks until completion.

```bash
./scripts/start-ralph.sh
```

Each iteration:
1. Reads the Pin (understand codebase)
2. Reads the Plan (find next task)
3. Executes ONE task
4. Runs tests
5. Commits if passing
6. Updates the Plan
7. Exits (loop restarts)

---

## Quick Start

### 1. Initialize the Methodology

```bash
# Clone the system
git clone <repo> ralph-system
cd ralph-system

# Install ralph-orchestrator dependencies
uv sync

# Initialize in your project (or use current directory)
./scripts/init-huntley.sh /path/to/your/project
```

### 2. Set Up Your Project

```bash
cd /path/to/your/project

# Edit the Pin with your project details
vim specs/readme.md

# Add your features, keywords, architecture
```

### 3. Discover Requirements

```bash
# Start a clarification session for a new feature
./scripts/clarify.sh my-feature

# Follow the AI interview
# Copy the generated spec to specs/my-feature.md
```

### 4. Create Implementation Plan

```bash
# Generate a plan from your spec
./scripts/plan.sh specs/my-feature.md

# Review and copy to specs/IMPLEMENTATION_PLAN.md
```

### 5. Run the Loop

```bash
# Attended mode (recommended to start)
./scripts/start-ralph.sh --attended

# Unattended mode (fully autonomous)
./scripts/start-ralph.sh --unattended --max 50
```

---

## File Reference

### Directory Structure

```
your-project/
├── specs/
│   ├── readme.md                 # THE PIN - Feature lookup table
│   ├── IMPLEMENTATION_PLAN.md    # Active task tracking
│   ├── templates/
│   │   ├── SPEC_TEMPLATE.md      # Template for new specs
│   │   └── IMPLEMENTATION_PLAN_TEMPLATE.md
│   └── [feature-name].md         # Individual feature specs
├── PROMPT.md                     # Loop execution instructions
├── AGENTS.md                     # Patterns and learnings
├── scripts/
│   ├── start-ralph.sh            # Main loop runner
│   ├── clarify.sh                # Phase 1: Requirements
│   ├── plan.sh                   # Phase 2: Planning
│   └── init-huntley.sh           # Project initializer
├── .claude/
│   └── clarify-session-*.md      # Session transcripts
└── .agent/
    ├── prompts/                  # Prompt archive
    ├── checkpoints/              # Git checkpoint markers
    └── metrics/                  # Performance data
```

### File Purposes

| File | Purpose | Update Frequency |
|------|---------|------------------|
| `specs/readme.md` | Ground AI in codebase | When adding features |
| `specs/IMPLEMENTATION_PLAN.md` | Track tasks | Every iteration |
| `AGENTS.md` | Document patterns | When discovering patterns |
| `PROMPT.md` | Loop instructions | Rarely (methodology changes) |
| `specs/*.md` | Feature specifications | During planning phase |

---

## Running the Loop

### Command Options

```bash
./scripts/start-ralph.sh [options]

Options:
  --attended      Pause after each iteration for review (default)
  --unattended    Run fully autonomous (use with caution!)
  --max N         Maximum iterations (default: 100)
  --agent NAME    AI agent: claude, kiro, gemini (default: claude)
  --prompt FILE   Prompt file (default: PROMPT.md)
  --dry-run       Test without executing
```

### Attended Mode (Recommended)

```bash
./scripts/start-ralph.sh --attended
```

After each iteration, you can:
- Review changes with `git diff`
- Check test results
- Continue or stop the loop

### Unattended Mode

```bash
./scripts/start-ralph.sh --unattended --max 20
```

The loop runs autonomously until:
- All tasks are complete (`LOOP_COMPLETE`)
- Maximum iterations reached
- Consecutive errors exceed threshold

### Using ralph-orchestrator Directly

```bash
# With config file
ralph -c ralph.yml

# With inline options
ralph run -a claude -P PROMPT.md --max-iterations 50 --verbose
```

---

## Best Practices

### Writing Good Specs

1. **Be Specific**: "Add validation to email field" not "Add validation"
2. **Include Examples**: Show input/output expectations
3. **Define Success**: Clear, measurable completion criteria
4. **List Keywords**: Multiple synonyms for search optimization

### Writing Good Tasks

1. **Atomic**: One task = one thing done
2. **Sized Right**: Completable in one context window
3. **Ordered**: Dependencies before dependents
4. **Testable**: Can verify completion

### Maintaining the Pin

1. **Update Immediately**: Add features as they're built
2. **Multiple Keywords**: More synonyms = better search hits
3. **Link Everything**: Specs, source files, plans
4. **Document Patterns**: Common approaches for consistency

### Managing Iterations

1. **Start Attended**: Watch the first few iterations
2. **Check Commits**: Review what's being committed
3. **Adjust Prompts**: If behavior is wrong, tune PROMPT.md
4. **Add Guardrails**: Document gotchas in AGENTS.md

---

## Troubleshooting

### Loop Not Completing Tasks

**Symptom**: AI marks tasks done without actually completing them.

**Solutions**:
- Add more specific task descriptions
- Break large tasks into smaller ones
- Add explicit success criteria
- Check AGENTS.md for missing patterns

### Context Rot Despite Fresh Context

**Symptom**: Quality degrades even with loop resets.

**Solutions**:
- Ensure IMPLEMENTATION_PLAN.md is being updated
- Check that AI is reading the Pin first
- Verify tests are actually running
- Add more detail to AGENTS.md

### AI Inventing Patterns

**Symptom**: AI creates new patterns instead of following existing ones.

**Solutions**:
- Add more keywords to specs/readme.md
- Document patterns explicitly in AGENTS.md
- Include "see existing pattern in X" in task descriptions
- Add IMPORTANT notes to PROMPT.md

### Tests Not Running

**Symptom**: AI commits without running tests.

**Solutions**:
- Add explicit test commands to AGENTS.md
- Include "run tests" in task descriptions
- Check PROMPT.md Phase 4 instructions
- Verify test commands work manually

### Loop Stuck on Same Task

**Symptom**: Same task marked in-progress repeatedly.

**Solutions**:
- Task may be too large - break it down
- Check for blockers in IMPLEMENTATION_PLAN.md
- Review error logs in `.agent/metrics/`
- Manually mark task as blocked with reason

---

## Advanced Usage

### Running Multiple Loops

You can run parallel loops on different features:

```bash
# Terminal 1: Feature A
./scripts/start-ralph.sh --prompt prompts/feature-a.md

# Terminal 2: Feature B
./scripts/start-ralph.sh --prompt prompts/feature-b.md
```

Ensure each has separate implementation plans.

### Custom Agents

Configure different AI providers in `ralph.yml`:

```yaml
agent: claude      # or: kiro, gemini, acp
adapters:
  claude:
    timeout: 300
    max_retries: 3
```

### Cost Tracking

Enable cost tracking in `ralph.yml`:

```yaml
max_cost: 50.0     # Stop at $50
enable_metrics: true
```

Review costs in `.agent/metrics/`.

---

## Philosophy Deep Dive

### Why "Deterministically Bad"?

> "The technique is deterministically bad in an undeterministic world."

This means:
- Failures are **predictable** and **informative**
- When something fails, you know **why**
- You can add guardrails to prevent recurrence
- Each failure makes the system **better**

### The Locomotive Engineer Metaphor

> "We are locomotive engineers now. Our job is to keep the locomotive on the track."

Traditional coding: You ARE the locomotive, carrying cargo by hand.

Huntley methodology: You ENGINEER the locomotive, keeping it on rails.

Your job is now:
- Setting up guardrails (specs, tests, patterns)
- Monitoring the loop (attended mode)
- Intervening when needed (blockers, corrections)
- Improving the system (AGENTS.md learnings)

### Why One Task Per Iteration?

1. **Minimal Context**: Less in the window = better results
2. **Clear Focus**: One goal = no confusion
3. **Clean Commits**: One task = one atomic commit
4. **Easy Recovery**: If it fails, only one thing to fix
5. **Progress Visibility**: Clear tracking of what's done

---

## Resources

- [Geoffrey Huntley's Ralph Page](https://ghuntley.com/ralph/)
- [ralph-orchestrator GitHub](https://github.com/mikeyobrien/ralph-orchestrator)
- [Original Video Transcript](./docs/huntley-video-transcript.md)

---

*"Me fail English? That's unpossible!" - Ralph Wiggum*

*Software development now costs $10.42/hour. The economics have changed. Adapt or be left behind.*
