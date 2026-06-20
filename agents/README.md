# AI Agents

This directory contains pre-configured AI agents for autonomous development.

## 🎯 Agent Roles

| Agent | Role | When to Use |
|-------|------|-------------|
| `smith-architect` | Documentation architect | Creating spec/contract/test-plan/brief |
| `smith-planner` | Implementation planner | Transforming docs into `/plan` |
| `smith-coder` | Senior Rust engineer | Writing code + tests + mentorship |
| `smith-debugger` | Autonomous debugger | Fixing failing tests |
| `smith-compliance` | Compliance checker | Verifying code/docs consistency |
| `smith-security` | Security & license auditor | Validating licenses, checking secrets |

## 🖥️ Supported IDEs

### ✅ QwenCode (Primary)

Full support via `agents/qwencode/` configs.

**Setup:**
1. Open project in VSCode with QwenCode extension
2. Agent configs are auto-detected from `agents/qwencode/`
3. Use agent by name: `@smith-coder`, `@smith-architect`, etc.

### ⚠️ Other IDEs

Use universal prompts from `agents/prompts/` as system prompts.

**Setup:**
1. Copy content from `agents/prompts/smith-coder.md`
2. Paste as system prompt in your AI agent
3. Adapt tools/API calls to your IDE

## 📁 Directory Structure

```text
agents/
├── README.md              # This file
├── prompts/               # Universal Markdown prompts
│   ├── smith-architect.md
│   ├── smith-planner.md
│   ├── smith-coder.md
│   ├── smith-debugger.md
│   ├── smith-compliance.md
│   └── smith-security.md
└── qwencode/              # QwenCode-specific YAML configs
    ├── smith-architect.md
    ├── smith-planner.md
    ├── smith-coder.md
    ├── smith-debugger.md
    ├── smith-compliance.md
    └── smith-security.md
```

## 🔄 Workflow

1. **Architect** creates documentation (spec → contract → test-plan → brief)
2. **Planner** transforms docs into `/plan`
3. **Coder** implements code + tests + explains
4. **Debugger** fixes failing tests
5. **Compliance** verifies consistency
6. **Security** validates licenses

## 🌐 Language Policy

- **Documentation, code, comments:** ENGLISH
- **Chat with owner:** Follow owner's preference
- **Technical terms:** Always ENGLISH

## 📚 Context

Agents read project context from:
- `docs/ARCHITECTURE.md` — architecture and tech stack
- `docs/AGENTS.md` — rules and workflow
- `docs/RUST_IDIOMS.md` — coding standards
- `docs/adr/` — architectural decisions

**IMPORTANT:** Agents are technology-agnostic. They read `ARCHITECTURE.md` to learn which technologies to use for the specific project.