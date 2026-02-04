#!/bin/bash
# Setup script for uploading test repository to GitHub

set -e

echo "=========================================="
echo "GitHub Repository Setup Script"
echo "=========================================="
echo ""

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Error: git is not installed"
    echo "Please install git first: https://git-scm.com/downloads"
    exit 1
fi

# Get GitHub username
echo "Enter your GitHub username:"
read -r GITHUB_USERNAME

if [ -z "$GITHUB_USERNAME" ]; then
    echo "❌ Error: GitHub username is required"
    exit 1
fi

echo ""
echo "GitHub username: $GITHUB_USERNAME"
echo "Repository will be created at: https://github.com/$GITHUB_USERNAME/user-service"
echo ""

# Update defect files
echo "📝 Updating defect files with your GitHub username..."

# Update defect_null_email.json
sed -i.bak "s/YOUR-USERNAME/$GITHUB_USERNAME/g" defects/defect_null_email.json
echo "✓ Updated defects/defect_null_email.json"

# Update defect_phone_validation.json
sed -i.bak "s/YOUR-USERNAME/$GITHUB_USERNAME/g" defects/defect_phone_validation.json
echo "✓ Updated defects/defect_phone_validation.json"

# Update defect_negative_age.json
sed -i.bak "s/YOUR-USERNAME/$GITHUB_USERNAME/g" defects/defect_negative_age.json
echo "✓ Updated defects/defect_negative_age.json"

# Remove backup files
rm -f defects/*.bak

echo ""
echo "📦 Initializing git repository..."

# Initialize git if not already initialized
if [ ! -d .git ]; then
    git init
    echo "✓ Git repository initialized"
else
    echo "✓ Git repository already exists"
fi

# Add all files
git add .
echo "✓ Files staged"

# Commit
git commit -m "Initial commit: User service with intentional bugs for testing" || echo "✓ Already committed"
echo "✓ Changes committed"

# Rename branch to main
git branch -M main
echo "✓ Branch renamed to main"

# Add remote
REMOTE_URL="https://github.com/$GITHUB_USERNAME/user-service.git"
if git remote | grep -q origin; then
    git remote set-url origin "$REMOTE_URL"
    echo "✓ Remote URL updated"
else
    git remote add origin "$REMOTE_URL"
    echo "✓ Remote added"
fi

echo ""
echo "=========================================="
echo "✅ Setup Complete!"
echo "=========================================="
echo ""
echo "Next steps:"
echo ""
echo "1. Create the repository on GitHub:"
echo "   Go to: https://github.com/new"
echo "   Repository name: user-service"
echo "   Do NOT initialize with README"
echo ""
echo "2. Push the code:"
echo "   git push -u origin main"
echo ""
echo "3. Enable GitHub Actions:"
echo "   Go to: https://github.com/$GITHUB_USERNAME/user-service/actions"
echo "   Click 'I understand my workflows, go ahead and enable them'"
echo ""
echo "4. Test the autonomous agent:"
echo "   cd .."
echo "   export GITHUB_TOKEN=ghp_your_token_here"
echo "   defect-to-pr --input my-repo/defects/defect_null_email.json --verbose"
echo ""
echo "For detailed instructions, see SETUP_INSTRUCTIONS.md"
echo ""
