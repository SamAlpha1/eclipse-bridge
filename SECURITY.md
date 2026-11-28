# Security Policy

Maintained by **SamAlpha1**.

## Reporting a vulnerability

Do not publish private keys, seed phrases, access tokens, passwords, or exploit details in public issues. Open a minimal issue without sensitive data and request a private contact path.

## Security principles

- Never commit secrets or wallet credentials.
- If a provider token or private credential was ever committed, treat it as compromised and revoke/rotate it at the provider immediately. Removing the file in a later commit does not erase the value from Git history.
- After rotation, review provider access logs and restrict the replacement token to the minimum required permissions and origins.
- Keep local key files and `.env` data out of Git.
- Review dependency and workflow changes before merging.
- Treat bridge transactions, RPC endpoints, and signing operations as security-sensitive.

Maintainer: https://github.com/SamAlpha1
X: https://x.com/samalpha_
