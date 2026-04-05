# Testing Claude PR Review

## Quick Test PR Commands

Run these commands to create a test PR:

```bash
# Create and switch to a new branch
git checkout -b test-claude-pr-review

# Make a small test change
echo "# Test Update" >> README.md
echo "" >> README.md
echo "Testing Claude automatic PR review functionality." >> README.md

# Commit the change
git add README.md
git commit -m "Test: Add note about Claude integration testing"

# Push the branch
git push origin test-claude-pr-review
```

## After Pushing

1. Go to: https://github.com/Patelrahul4884/uigen
2. You'll see a banner: "test-claude-pr-review had recent pushes"
3. Click "Compare & pull request"
4. Fill in PR details and click "Create pull request"
5. Wait for Claude's automatic review (30-60 seconds)

## Expected Results

Claude should automatically:
- ✅ Analyze your changes
- ✅ Review code quality
- ✅ Check for security issues
- ✅ Post a detailed review comment

## If It Doesn't Work

If @claude doesn't respond after 2-3 minutes:

1. **Check Actions tab:** https://github.com/Patelrahul4884/uigen/actions
   - Look for workflow runs
   - Check for any errors

2. **Add API Key (if needed):**
   - Go to: https://console.anthropic.com/
   - Get your API key
   - Add to: https://github.com/Patelrahul4884/uigen/settings/secrets/actions
   - Name: `ANTHROPIC_API_KEY`
   - Value: Your API key

3. **Check Claude.ai Connection:**
   - Go to: https://claude.ai/code
   - Verify GitHub integration is active
   - Check repository permissions
