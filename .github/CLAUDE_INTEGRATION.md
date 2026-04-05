# Claude Code GitHub Integration

This repository is configured to use Claude Code within GitHub Actions for automated assistance with issues, pull requests, and code reviews.

## Features

### 1. Mention Support (`@claude`)
Mention `@claude` in any issue or pull request comment to get help with:
- Bug fixes and debugging
- Feature implementation
- Code refactoring
- Testing and validation
- Documentation updates

**Example:**
```
@claude Can you fix the authentication bug described in this issue?
@claude Please add tests for the new VirtualFileSystem methods
@claude Review the performance of the component preview rendering
```

### 2. Automatic PR Reviews
Every pull request automatically receives:
- Code quality analysis
- Security vulnerability checks
- Best practices review
- Architecture impact assessment
- Testing recommendations

## Setup Instructions

### Prerequisites
1. This repository must be on GitHub
2. You need owner or admin access to the repository
3. You need an Anthropic API key

### Step 1: Add Anthropic API Key

1. Get your API key from https://console.anthropic.com/
2. Go to your repository Settings → Secrets and variables → Actions
3. Click "New repository secret"
4. Name: `ANTHROPIC_API_KEY`
5. Value: Your Anthropic API key
6. Click "Add secret"

### Step 2: Push These Workflows

```bash
# Initialize git if not already done
git init

# Add the workflow files
git add .github/

# Commit
git commit -m "Add Claude Code GitHub integration"

# Create repository on GitHub (if not exists)
# Then push
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git push -u origin main
```

### Step 3: Enable Actions

1. Go to your repository on GitHub
2. Click on the "Actions" tab
3. If prompted, click "I understand my workflows, go ahead and enable them"

## Usage

### Using @claude Mentions

1. **In Issues:**
   ```
   @claude Please implement dark mode support for the component generator
   ```

2. **In Pull Request Comments:**
   ```
   @claude Can you review the changes in src/lib/file-system.ts and suggest improvements?
   ```

3. **In PR Review Comments:**
   ```
   @claude This function looks complex, can you refactor it for better readability?
   ```

### Automatic PR Reviews

When you create a pull request, Claude will automatically:
1. Analyze all changed files
2. Check for code quality issues
3. Verify security best practices
4. Review architectural impact
5. Post a detailed review comment

## Customizing the Workflows

### Modify Setup Steps

Edit `.github/workflows/claude-mention.yml` to add project-specific setup:

```yaml
- name: Additional Setup
  run: |
    # Add your custom setup commands
    npm run custom-script
```

### Update Custom Instructions

Modify the `custom_instructions` section in the workflow files to provide:
- Project-specific context
- Coding standards
- Testing requirements
- Deployment procedures

### Adjust Tool Permissions

If you add new MCP servers, update the `allowed_tools` list:

```yaml
allowed_tools: >-
  Read,
  Write,
  Edit,
  your_mcp__tool_name
```

## Best Practices

1. **Be Specific:** When mentioning @claude, provide clear context and requirements
2. **One Task at a Time:** Break complex requests into smaller, focused tasks
3. **Review Changes:** Always review Claude's changes before merging
4. **Iterate:** Use follow-up comments to refine solutions
5. **Test Locally:** Test significant changes in your local environment first

## Troubleshooting

### Claude Doesn't Respond
- Check that ANTHROPIC_API_KEY is set in repository secrets
- Verify the workflow runs in the Actions tab
- Check for any error messages in the workflow logs

### Permission Errors
- Ensure the workflow has correct permissions in the YAML file
- Check that the GitHub token has necessary access

### Server Startup Fails
- Review the "Start development server" step in the workflow
- Adjust timeout values if needed
- Check for port conflicts

## Costs

Claude Code GitHub integration uses your Anthropic API credits:
- Each @claude mention triggers an API call
- Each PR review uses API credits
- Monitor usage at https://console.anthropic.com/

## Learn More

- [Claude Code Documentation](https://docs.anthropic.com/claude-code)
- [GitHub Actions Documentation](https://docs.github.com/actions)
- [Anthropic API Documentation](https://docs.anthropic.com/)

## Support

For issues with:
- **Claude Code:** https://github.com/anthropics/claude-code/issues
- **This Integration:** Open an issue in this repository
- **Anthropic API:** https://support.anthropic.com/
