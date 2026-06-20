# rust-agent-template

A production-ready Rust workspace template optimized for **AI-assisted development**, strict contracts, and **lib-first architecture**.

## ✨ Features

- 🏗️ **Lib-first workspace**: `core` → `runtime` → `cli` separation
- 🤖 **AI agents ready**: 6 pre-configured agents (architect, planner, coder, debugger, compliance, security)
- 📋 **Documentation-driven**: specification → contract → test-plan → brief workflow
- 🔐 **License compliance**: `cargo-deny` integration, automated third-party notices
- 🧪 **Testing standards**: unit + integration tests, mocks, edge cases
- 🚀 **CI/CD ready**: GitHub Actions for test, clippy, fmt, deny, audit

## 🚀 Quick Start

### Option 1: GitHub Template (recommended)
1. Click **"Use this template"** → **"Create a new repository"**
2. Clone your new repository:
   ```bash
   git clone https://github.com/YOUR_USERNAME/YOUR_PROJECT.git
   cd YOUR_PROJECT
   ```
3. Run initialization script:
   ```bash
   chmod +x scripts/setup.sh
   ./scripts/setup.sh your-project-name
   ```

### Option 2: Manual clone
```bash
git clone https://github.com/YOUR_USERNAME/rust-agent-template.git your-project
cd your-project
./scripts/setup.sh your-project
```

The `setup.sh` script will:
- Replace all `{{project_name}}` placeholders with your project name
- Rename crate directories
- Update `Cargo.toml` files
- Initialize a fresh git repository

## 📁 Project Structure

```text
your-project/
├── crates/
│   ├── your-project-core/       # 🧠 Pure business logic (lib-first)
│   ├── your-project-runtime/    # ⚙️ Backends, integrations, external deps
│   └── your-project-cli/        # 💻 Binary entrypoint
├── docs/
│   ├── ARCHITECTURE.md          # Project architecture (edit this!)
│   ├── AGENTS.md                # AI agent rules
│   ├── RUST_IDIOMS.md           # Code standards
│   ├── LICENSE_POLICY.md        # License rules
│   ├── templates/               # Doc templates
│   ├── design/<module>/         # Per-module docs
│   └── adr/                     # Architecture Decision Records
├── agents/
│   ├── prompts/                 # Universal agent prompts (Markdown)
│   └── qwencode/                # QwenCode-specific configs
└── scripts/
    └── setup.sh                 # Project initializer
```

## 🤖 AI Agents

This template includes 6 specialized agents for autonomous development:

| Agent | Role |
|-------|------|
| `smith-architect` | Creates specification/contract/test-plan/brief |
| `smith-planner` | Transforms docs into `/plan` and `brief.md` |
| `smith-coder` | Implements code + explains (mentorship) |
| `smith-debugger` | Autonomously fixes failing tests |
| `smith-compliance` | Checks documentation and code consistency |
| `smith-security` | Validates licenses and secrets |

See [`agents/README.md`](agents/README.md) for detailed instructions.

### Supported IDEs
- ✅ **QwenCode** (primary, full support via `agents/qwencode/`)
- ⚠️ **Other IDEs** — use `agents/prompts/` as system prompts (manual adaptation)

## 📋 Development Workflow

1. **Architect** creates `specification.md` → `contract.md` → `test-plan.md` → `brief.md`
2. **Planner** transforms docs into `/plan` (approved)
3. **Coder** implements code + tests + mentorship explanation
4. **Debugger** fixes failing tests autonomously
5. **Compliance** verifies consistency
6. **Security** checks licenses before `cargo add`

## 🔐 License Policy

Before adding any dependency:
1. Check license on crates.io
2. Verify it's in the allowed list (see `docs/LICENSE_POLICY.md`)
3. Run `cargo deny check licenses`
4. Update `THIRD_PARTY_NOTICES.md`

Allowed licenses: `MIT`, `Apache-2.0`, `BSD-2-Clause`, `BSD-3-Clause`, `ISC`, `Unicode-3.0`, `Zlib`

## 🛠️ Development Commands

```bash
# Build
cargo build

# Test
cargo test
cargo test -- --nocapture

# Quality
cargo clippy -- -D warnings
cargo fmt
cargo fmt --check

# Security
cargo deny check licenses
cargo audit

# Run CLI
cargo run --bin {{project_name}}-cli -- --help
```

## 📚 Documentation

- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) — Project architecture
- [`docs/AGENTS.md`](docs/AGENTS.md) — AI agent rules
- [`docs/RUST_IDIOMS.md`](docs/RUST_IDIOMS.md) — Rust coding standards
- [`docs/LICENSE_POLICY.md`](docs/LICENSE_POLICY.md) — License policy
- [`agents/README.md`](agents/README.md) — AI agents guide

## 📝 License

Dual-licensed under:
- [MIT License](LICENSE-MIT)
- [Apache License 2.0](LICENSE-APACHE)

Third-party dependencies: see [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)