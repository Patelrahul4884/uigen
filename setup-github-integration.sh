#!/bin/bash

# UIGen GitHub Integration Setup Script
# This script helps you set up the Claude Code GitHub integration

set -e

echo "🚀 UIGen - Claude Code GitHub Integration Setup"
echo "================================================"
echo ""

# Check if git is initialized
if [ ! -d .git ]; then
    echo "📦 Initializing git repository..."
    git init
    echo "✅ Git repository initialized"
else
    echo "✅ Git repository already initialized"
fi

# Check for .gitignore
if [ ! -f .gitignore ]; then
    echo "⚠️  No .gitignore found. Creating one..."
    cat > .gitignore << 'EOF'
# Dependencies
node_modules/
.pnp
.pnp.js

# Testing
coverage/

# Next.js
.next/
out/
build/
dist/

# Production
*.log
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# Environment variables
.env
.env.local
.env.development.local
.env.test.local
.env.production.local

# IDEs
.vscode/
.idea/
*.swp
*.swo
*~

# OS
.DS_Store
Thumbs.db

# Prisma
prisma/*.db
prisma/*.db-journal

# Playwright
.playwright-mcp/
*.png

# Misc
.turbo
EOF
    echo "✅ .gitignore created"
fi

# Stage all files
echo ""
echo "📝 Staging files for commit..."
git add .

# Check if there are changes to commit
if git diff --staged --quiet; then
    echo "ℹ️  No changes to commit"
else
    # Create initial commit
    echo "💾 Creating initial commit..."
    git commit -m "Initial commit: UIGen with Claude Code GitHub integration

- React component generator with AI assistance
- Virtual File System for component management
- Live preview with Babel transpilation
- Tailwind CSS styling
- Prisma database with SQLite
- JWT authentication
- Claude Code GitHub integration workflows"
    echo "✅ Initial commit created"
fi

# Check if branch is main
CURRENT_BRANCH=$(git branch --show-current)
if [ "$CURRENT_BRANCH" != "main" ]; then
    echo ""
    echo "🔀 Renaming branch to 'main'..."
    git branch -M main
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "📋 Next Steps:"
echo "==============="
echo ""
echo "1. Create a new repository on GitHub:"
echo "   👉 https://github.com/new"
echo "   - Name it 'uigen' (or your preferred name)"
echo "   - Make it public or private"
echo "   - DON'T initialize with README, .gitignore, or license"
echo ""
echo "2. Get your Anthropic API key:"
echo "   👉 https://console.anthropic.com/"
echo ""
echo "3. Add the API key to GitHub Secrets:"
echo "   - Go to: Repository → Settings → Secrets and variables → Actions"
echo "   - Click 'New repository secret'"
echo "   - Name: ANTHROPIC_API_KEY"
echo "   - Value: Your Anthropic API key"
echo ""
echo "4. Push to GitHub:"
echo "   Run these commands (replace YOUR_USERNAME and YOUR_REPO):"
echo ""
echo "   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git"
echo "   git push -u origin main"
echo ""
echo "5. Enable GitHub Actions:"
echo "   - Go to the Actions tab on GitHub"
echo "   - Click 'I understand my workflows, go ahead and enable them'"
echo ""
echo "6. Start using @claude in issues and PRs!"
echo ""
echo "📖 For more details, see: .github/CLAUDE_INTEGRATION.md"
echo ""
