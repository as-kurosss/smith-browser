#!/bin/bash
set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}🚀 Rust Agent Template Setup${NC}"
echo ""

# Check arguments
if [ -z "$1" ]; then
    echo -e "${RED}❌ Error: Project name is required${NC}"
    echo ""
    echo "Usage: ./scripts/setup.sh <project-name>"
    echo "Example: ./scripts/setup.sh my-awesome-project"
    exit 1
fi

PROJECT_NAME="$1"

# Convert project name to underscore version for library names
PROJECT_NAME_UNDERSCORES="${PROJECT_NAME//-/_}"

# Validate project name (lowercase, hyphens, numbers)
if ! [[ "$PROJECT_NAME" =~ ^[a-z0-9-]+$ ]]; then
    echo -e "${RED}❌ Error: Project name must be lowercase, contain only letters, numbers, and hyphens${NC}"
    exit 1
fi

echo -e "${YELLOW}📝 Project name: ${PROJECT_NAME}${NC}"
echo -e "${YELLOW}📝 Library prefix: ${PROJECT_NAME_UNDERSCORES}${NC}"
echo ""

# Replace {{project_name}} in all files (for package names, directories)
echo "🔄 Replacing placeholders..."
find . -type f \
    -not -path './.git/*' \
    -not -path './target/*' \
    -not -name 'setup.sh' \
    -not -name 'setup.ps1' \
    -exec sed -i.bak "s/{{project_name}}/$PROJECT_NAME/g" {} +

# Replace {{project_name_underscores}} for library names
find . -type f \
    -not -path './.git/*' \
    -not -path './target/*' \
    -exec sed -i.bak "s/{{project_name_underscores}}/$PROJECT_NAME_UNDERSCORES/g" {} +

# Remove backup files
find . -name '*.bak' -delete

# Rename crate directories
echo "📁 Renaming crate directories..."
if [ -d "crates/{{project_name}}-core" ]; then
    mv "crates/{{project_name}}-core" "crates/$PROJECT_NAME-core"
fi
if [ -d "crates/{{project_name}}-runtime" ]; then
    mv "crates/{{project_name}}-runtime" "crates/$PROJECT_NAME-runtime"
fi
if [ -d "crates/{{project_name}}-cli" ]; then
    mv "crates/{{project_name}}-cli" "crates/$PROJECT_NAME-cli"
fi

# Make scripts executable
echo "🔧 Making scripts executable..."
chmod +x scripts/*.sh
chmod +x scripts/*.ps1 2>/dev/null || true

# Initialize git repository
echo "📦 Initializing git repository..."
if [ -d ".git" ]; then
    echo -e "${YELLOW}⚠️  Git repository already exists, skipping initialization${NC}"
else
    rm -rf .git
    git init
    git add .
    git commit -m "Initial commit: $PROJECT_NAME

Generated from rust-agent-template"
fi

echo ""
echo -e "${GREEN}✅ Setup complete!${NC}"
echo ""
echo "📋 Next steps:"
echo "  1. Edit docs/ARCHITECTURE.md to define your project's technology stack"
echo "  2. Edit docs/AGENTS.md to customize agent rules"
echo "  3. Run: cargo build"
echo "  4. Run: cargo test"
echo "  5. Start coding!"
echo ""
echo "📚 Documentation:"
echo "  - docs/ARCHITECTURE.md — Project architecture"
echo "  - docs/AGENTS.md — AI agent rules"
echo "  - agents/README.md — How to use agents"
echo ""
echo -e "${YELLOW}🤖 Happy coding with AI agents!${NC}"