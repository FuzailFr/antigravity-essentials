# Antigravity Essentials — Safety & Engineering Rules

- **Deletion:** Never run destructive deletion commands (`rm -rf`, `find -delete`) without explicit approval.
- **Secrets:** Never read, print, or commit `.env*`, `*.pem`, `*.key`, `~/.ssh`, `~/.aws`, or credentials.
- **Git:** Never force-push (`git push --force`), `git reset --hard`, or rewrite shared history without approval.
- **Production:** Never run production deploys, `npm publish`, `terraform destroy`, or `DROP TABLE` without explicit confirmation.
