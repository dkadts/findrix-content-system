# Security

## Credentials

Never commit:

- `.env` files;
- Ahrefs, Notion, Figma, GitHub or model-provider tokens;
- NotebookLM browser cookies or `storage_state.json`;
- private keys or exported browser profiles.

Use `.env.example` only for variable names and documentation. OAuth services must be authorized separately by each teammate.

## Accidental exposure

If a secret reaches Git history:

1. revoke or rotate it immediately;
2. stop using the affected credential;
3. notify the repository owner;
4. remove it from history only after rotation;
5. verify remote logs and integrations.

Do not paste suspected secrets into issues, pull requests or agent conversations.

## Content privacy

The repository may include unpublished drafts, internal product canon and interview-derived material. Keep the repository private unless every included artifact has been cleared for public distribution.
