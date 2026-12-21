# Security and Privacy

## Never commit
- Passwords, API keys, OAuth tokens, cookies, recovery codes, private keys.
- Identity documents, financial account details, medical records, or other sensitive personal data.
- Raw private chat exports or third-party personal information.
- Proprietary work files unless you have permission to store them here.

## Safe defaults
- Keep the repository private.
- Use a password manager for secrets, not Markdown.
- Use environment variables or an OS secret store for local integrations.
- Start integrations with read-only permissions and least privilege.
- Review every AI-generated memory update before committing.
- Maintain an independent encrypted backup; Git history is not a backup against account loss.
- Enable two-factor authentication on GitHub.

## If a secret is exposed
Revoke or rotate it immediately. Deleting the line from the latest commit does not remove it from Git history.
