# Auto-Github

An AI-assisted open source contribution framework — **strategy-driven, human-in-the-loop, resume-ready**.

Auto-Github is not a bot that spams PRs. It's a **methodology + tooling system** that helps you build a coherent, long-term open source contribution narrative with AI assistance.

## Why Auto-Github?

Most developers' open source contributions look like this: randomly find an issue → submit a PR → move on. No strategy, no narrative, no compounding value.

Auto-Github flips the model:

1. **Define your narrative first** (who you are in open source)
2. **Choose repositories strategically** (1 primary + 1 secondary)
3. **Execute with minimal, correct patches** (AI-assisted, human-approved)
4. **Compound into resume-ready assets** (every PR builds your story)

## Core Design Principles

### 1. Narrative-Driven, Not Issue-Driven

Every contribution serves a unified narrative: **Agent Engineering / AI Engineering / Developer Productivity**. You don't chase random issues — you build expertise in focused areas.

### 2. Moderate Automation (Human-in-the-Loop)

| AI Does | Human Does |
|---------|-----------|
| Analyze issues | Confirm approach |
| Identify modules & risks | Approve code changes |
| Draft PR descriptions | Commit & push |
| Draft review replies | Publish comments |
| Generate resume material | Decide when to ship |

**Rule: Every externally visible action requires human confirmation.**

### 3. Minimal Effective Patch

- Each PR solves **one complete issue**
- Target **3-10 files** per PR
- No opportunistic refactoring
- Scope expansion requires explicit warning

### 4. Engineering Impact First

Resume value ordering:
- Problem analysis > Lines of code
- Minimal correct fix > Large refactor
- Test coverage > Feature count
- Collaboration quality > Technical showing off

## Architecture

```
auto-github/
├── .claude/
│   ├── CLAUDE.md              # Core rules (highest priority)
│   ├── skills/                # 4 workflow skills
│   │   ├── intake-issue/      # Analyze before claiming
│   │   ├── fix-issue/         # Implement with guardrails
│   │   ├── review-loop/       # Handle review feedback
│   │   └── resume-proof/      # Generate resume material
│   └── scripts/               # Dependency checks, validation
├── profiles/_template/        # Repository profile templates
├── templates/                 # PR, issue, review reply templates
├── profiles/                  # gitignored - your real repo profiles
├── contributions/             # gitignored - your resume assets
├── workspace/                 # gitignored - cloned repos
└── plans/                     # gitignored - maintenance notes
```

### Four-Skill Workflow

```
intake-issue → fix-issue → review-loop → resume-proof
  analyze        implement     iterate        compound
```

Each skill follows the same structure:
1. **Pre-conditions**: What must be true before starting
2. **Execution rules**: What to do and what not to do
3. **Pause conditions**: When to stop and ask the human
4. **Output**: What draft to generate (never auto-publish)

### Repository Profile System

| File | Answers | Purpose |
|------|---------|---------|
| `repo-profile.md` | What is this repo? | Decision map for contributions |
| `contribution-strategy.md` | What to prioritize? | Priority rules |
| `narrative.md` | How does this fit my story? | Resume connection point |

## Quick Start

### Prerequisites

- [Claude Code](https://docs.anthropic.com/en/docs/claude-code) installed
- GitHub CLI (`gh`) installed and authenticated
- Git configured

### Setup

1. **Clone this repo**:
   ```bash
   git clone https://github.com/your-username/auto-github.git
   cd auto-github
   ```

2. **Copy profile templates**:
   ```bash
   cp -r profiles/_template profiles/main-repo
   # Edit the 3 files in profiles/main-repo/ with your target repo info
   ```

3. **Fork & clone your target repo**:
   ```bash
   mkdir -p workspace/repos
   gh repo fork target-org/target-repo --clone=false
   git clone https://github.com/your-username/target-repo.git workspace/repos/target-repo
   ```

4. **Start contributing**:
   - Use `/intake-issue` to analyze an issue before claiming
   - Use `/fix-issue` to implement a fix with guardrails
   - Use `/review-loop` to handle PR feedback
   - Use `/resume-proof` to generate resume material after merge

### Verification Levels

When working on a fix, Auto-Github enforces a verification hierarchy:

| Level | Check | Blocks PR? |
|-------|-------|-----------|
| 1 | Syntax validation (`py_compile`) | Yes |
| 2 | Import validation (dependencies) | Yes |
| 3 | Local run (service starts) | Must note if failed |
| 4 | End-to-end test | Must note if incomplete |

PR descriptions must honestly declare the verification level reached.

## Key Files

| File | Purpose |
|------|---------|
| `.claude/CLAUDE.md` | Core rules and constraints (loaded into every conversation) |
| `.claude/skills/*/SKILL.md` | Workflow skill definitions |
| `templates/issue-claim.md` | Comment templates for claiming issues |
| `templates/draft-pr.md` | PR description templates |
| `templates/review-reply.md` | Review response templates |
| `profiles/_template/` | Blank templates for new repo profiles |

## What Auto-Github Is Not

- Not a GitHub Actions bot
- Not an issue crawler
- Not an automated PR generator
- Not a replacement for understanding the code you change

## What Auto-Github Is

- A **methodology** for strategic open source contribution
- A **tool system** that enforces good practices through skills and templates
- A **framework** for building long-term contribution narratives
- A **safety net** that catches common mistakes before they become external

## License

MIT
