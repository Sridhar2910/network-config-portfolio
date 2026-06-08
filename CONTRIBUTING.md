# Contributing

## Scope

This repository stores sanitized network configurations, supporting documentation, templates, and topology notes.

## Rules For Contributions

1. Do not commit secrets or raw production configs.
2. Keep changes small and focused.
3. Update related documentation when changing a config.
4. Use the established naming conventions.
5. Prefer one logical change per commit.

## Pull Request Checklist

- Sensitive data removed or replaced with placeholders
- Device notes updated if behavior changed
- Inventory updated if a new device was added
- Change log added for major updates
- File names and folder placement follow repository standards

## Naming Convention

- Devices: `<site>-<role>-<number>`
- Branches: `feature/...`, `fix/...`, `docs/...`, `chore/...`
- Commits: `type: short summary`

## Review Guidance

When reviewing a change, check:

- Is the config safe to publish?
- Is the device role clear from the notes?
- Are the changes documented well enough for another engineer to understand?
- Is the file located in the correct vendor and site path?
