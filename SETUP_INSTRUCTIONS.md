# Setup Instructions for Testing Autonomous Agent

This guide will help you set up the test repository on GitHub and run the autonomous defect-to-PR agent.

## Step 1: Upload Repository to GitHub

### Option A: Using GitHub Web Interface

1. **Create a new repository on GitHub:**
   - Go to https://github.com/new
   - Repository name: `user-service`
   - Description: "Test repository for autonomous defect-to-PR workflow"
   - Visibility: Public or Private (your choice)
   - **Do NOT** initialize with README, .gitignore, or license
   - Click "Create repository"

2. **Upload the my-repo folder:**
   ```bash
   cd my-repo
   git init
   git add .
   git commit -m "Initial commit: User service with intentional bugs"
   git branch -M main
   git remote add origin https://github.com/YOUR-USERNAME/user-service.git
   git push -u origin main
   ```

### Option B: Using GitHub CLI

```bash
cd my-repo
git init
git add .
git commit -m "Initial commit: User service with intentional bugs"
gh repo create user-service --public --source=. --remote=origin --push
```

## Step 2: Verify Repository Setup

Check that your repository has:
- ✓ Source code in `src/user_service/`
- ✓ Tests in `tests/`
- ✓ GitHub Actions workflow in `.github/workflows/ci.yml`
- ✓ Defect files in `defects/`

Visit: `https://github.com/YOUR-USERNAME/user-service`

## Step 3: Enable GitHub Actions

1. Go to your repository on GitHub
2. Click on "Actions" tab
3. If prompted, click "I understand my workflows, go ahead and enable them"
4. The CI workflow should now be enabled

## Step 4: Configure Branch Protection (Recommended)

1. Go to Settings → Branches
2. Click "Add rule" or "Add branch protection rule"
3. Branch name pattern: `main`
4. Enable:
   - ✓ Require a pull request before merging
   - ✓ Require status checks to pass before merging
   - ✓ Require branches to be up to date before merging
   - Select required checks: `test`, `lint`
5. Save changes

## Step 5: Update Defect Files

Update the repository name in all defect files:

```bash
# In my-repo/defects/ directory
# Replace YOUR-USERNAME with your actual GitHub username

# defect_null_email.json
# defect_phone_validation.json
# defect_negative_age.json
```

Change:
```json
"repository": "YOUR-USERNAME/user-service"
```

To:
```json
"repository": "your-actual-username/user-service"
```

## Step 6: Set Up Autonomous Agent

### Install the Agent

```bash
# Go back to the autonomous-defect-to-pr directory
cd ..

# Install the agent
pip install -e .

# Verify installation
defect-to-pr --help
```

### Configure GitHub Token

```bash
# Create a GitHub personal access token
# 1. Go to: https://github.com/settings/tokens
# 2. Click "Generate new token (classic)"
# 3. Select scopes: repo (full control)
# 4. Generate and copy the token

# Set the token
export GITHUB_TOKEN=ghp_your_actual_token_here
```

## Step 7: Test the Autonomous Agent

### Test 1: Fix Null Email Bug

```bash
# Copy the defect file to the agent directory
cp my-repo/defects/defect_null_email.json .

# Run the autonomous agent
defect-to-pr --input defect_null_email.json --verbose
```

**Expected Result:**
- Agent parses the defect
- Generates code fix for null email handling
- Creates unit tests
- Creates branch: `bugfix/USER-101-fix-null-pointer-exception`
- Creates draft PR
- CI runs and should pass
- PR URL is displayed

### Test 2: Add Phone Validation

```bash
# Copy the defect file
cp my-repo/defects/defect_phone_validation.json .

# Run the agent
defect-to-pr --input defect_phone_validation.json --verbose
```

**Expected Result:**
- Agent implements phone validation
- Adds E.164 format validation
- Creates comprehensive tests
- Creates branch: `bugfix/USER-102-add-phone-number-format-validation`
- Creates draft PR
- CI runs and should pass

### Test 3: Fix Negative Age Bug

```bash
# Copy the defect file
cp my-repo/defects/defect_negative_age.json .

# Run the agent
defect-to-pr --input defect_negative_age.json --verbose
```

**Expected Result:**
- Agent adds negative age validation
- Updates error messages
- Creates tests for edge cases
- Creates branch: `bugfix/USER-103-reject-negative-ages`
- Creates draft PR
- CI runs and should pass

## Step 8: Review the PRs

For each test, review the generated PR:

```bash
# View PRs using GitHub CLI
gh pr list --repo YOUR-USERNAME/user-service

# View a specific PR
gh pr view <PR-NUMBER> --web
```

**What to Check:**
- ✓ Code changes are minimal and focused
- ✓ Tests cover all acceptance criteria
- ✓ PR description is complete
- ✓ Branch naming follows convention
- ✓ CI checks are passing
- ✓ PR is in draft status

## Step 9: Approve and Merge (Optional)

If you want to merge the fixes:

```bash
# Review the PR
gh pr view <PR-NUMBER>

# Approve the PR
gh pr review <PR-NUMBER> --approve

# Mark as ready for review (remove draft status)
gh pr ready <PR-NUMBER>

# Merge the PR
gh pr merge <PR-NUMBER> --squash
```

## Troubleshooting

### Issue: CI Workflow Not Running

**Solution:**
1. Go to Actions tab on GitHub
2. Enable workflows if disabled
3. Push a new commit to trigger CI

### Issue: "Repository not found"

**Solution:**
1. Verify repository name in defect JSON files
2. Check GitHub token has access to the repository
3. Ensure repository is public or token has private repo access

### Issue: "Insufficient permissions"

**Solution:**
1. Verify GitHub token has `repo` scope
2. Check you have write access to the repository
3. Regenerate token if needed

### Issue: Tests Fail Locally

**Solution:**
```bash
cd my-repo

# Install dependencies
pip install -r requirements.txt

# Run tests
pytest -v

# Check Python version
python --version  # Should be 3.8+
```

## Expected Test Results

### Before Agent Fixes

```bash
cd my-repo
pytest -v
```

**Expected:** All existing tests pass (but bugs exist in untested code paths)

### After Agent Fixes

Each PR should:
- Add new tests that would fail without the fix
- Fix the bug
- All tests pass including new ones
- CI passes

## Next Steps

After successful testing:

1. **Review the generated code** - Check quality and style
2. **Test with more complex defects** - Try edge cases
3. **Integrate with Jira** - Connect to real Jira tickets
4. **Set up automation** - Schedule regular runs
5. **Deploy to production repos** - Use with real services

## Support

If you encounter issues:

1. Check the execution logs: `defect-to-pr --input defect.json --verbose`
2. Review the workflow state: `cat state.json | jq`
3. Check GitHub Actions logs on the repository
4. Refer to [AUTONOMOUS_EXECUTION_GUIDE.md](../AUTONOMOUS_EXECUTION_GUIDE.md)
5. Refer to [CONFIGURATION.md](../CONFIGURATION.md)

## Clean Up

To reset the repository for another test:

```bash
# Delete all branches except main
git branch | grep -v "main" | xargs git branch -D

# Or delete the repository and start over
gh repo delete YOUR-USERNAME/user-service --yes
```

Then repeat from Step 1.
