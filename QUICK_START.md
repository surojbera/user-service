# Quick Start Guide

Get up and running in 5 minutes!

## Prerequisites

- Python 3.8+
- Git
- GitHub account
- GitHub personal access token

## 1. Upload to GitHub (2 minutes)

```bash
cd my-repo
git init
git add .
git commit -m "Initial commit"
git branch -M main

# Replace YOUR-USERNAME with your GitHub username
git remote add origin https://github.com/YOUR-USERNAME/user-service.git
git push -u origin main
```

## 2. Update Defect Files (1 minute)

Edit these files and replace `YOUR-USERNAME` with your actual GitHub username:
- `defects/defect_null_email.json`
- `defects/defect_phone_validation.json`
- `defects/defect_negative_age.json`

## 3. Set Up Agent (1 minute)

```bash
# Go back to the autonomous-defect-to-pr directory
cd ..

# Install
pip install -e .

# Set GitHub token
export GITHUB_TOKEN=ghp_your_token_here
```

## 4. Run First Test (1 minute)

```bash
# Copy defect file
cp my-repo/defects/defect_null_email.json .

# Run agent
defect-to-pr --input defect_null_email.json --verbose
```

## 5. Check Results

Open the PR URL displayed in the output!

## What You Should See

```
✓ Defect parsed: USER-101
✓ Code fix generated
✓ Tests created
✓ Branch created: bugfix/USER-101-fix-null-pointer-exception
✓ Draft PR created: https://github.com/YOUR-USERNAME/user-service/pull/1
✓ CI passed

Workflow completed successfully! 🎉
```

## Next Steps

- Review the PR on GitHub
- Try the other defect files
- Create your own defects
- Read [SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md) for details

## Troubleshooting

**"Repository not found"**
- Check you updated the repository name in defect JSON files
- Verify the repository exists on GitHub

**"Permission denied"**
- Check your GitHub token has `repo` scope
- Verify you have write access to the repository

**"CI not running"**
- Go to Actions tab on GitHub
- Enable workflows if disabled

## Need Help?

See [SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md) for detailed instructions.
