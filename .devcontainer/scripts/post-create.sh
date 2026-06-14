#!/bin/bash
set -e

echo "🔧 Running post-create setup..."

# Create Maven repository directory if it doesn't exist
echo "📁 Setting up Maven local repository..."
mkdir -p .maven/repository

# Setup OpenCode configuration
echo "🤖 Setting up OpenCode configuration..."
mkdir -p /home/vscode/.opencode
if [ -f .devcontainer/opencode/opencode.json ]; then
  # Use envsubst to expand environment variables in the config
  envsubst < .devcontainer/opencode/opencode.json > /home/vscode/.opencode/opencode.json
  echo "   ✓ Copied opencode.json to /home/vscode/.opencode/ (with env vars expanded)"
fi

cp .devcontainer/skills/AGENTS.md ./

# Setup Java LS working dir
# mkdir -p .vscode/jdt-workspace
# ln -s \
#   "$(pwd)/.vscode/jdt-workspace" \
#   /home/vscode/.vscode-server/data/User/workspaceStorage

# Setup m2 repo locally
mkdir -p .vscode/.m2/repository
cp .devcontainer/m2/settings.xml .vscode/.m2/

# Verify Java installation
echo "☕ Java version:"
java --version

# Verify Maven installation
echo "📦 Maven version:"
mvn --version

# Verify Git installation
echo "🔀 Git version:"
git --version

echo "✅ Post-create setup complete!"
