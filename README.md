# Network Config Portfolio

This repository is a starter template for storing sanitized network device configurations, design notes, topology documentation, and change history in Git.

## Purpose

Use this repository to:

- Maintain a clean portfolio of network configurations
- Track changes over time with Git
- Organize configs by vendor, site, and device
- Document design intent and operational notes
- Share examples safely after sanitizing sensitive data

## Repository Structure

```text
network-config-portfolio/
|-- README.md
|-- CONTRIBUTING.md
|-- LICENSE
|-- .gitignore
|-- docs/
|   |-- lab-overview.md
|   |-- standards.md
|   `-- topology/
|       `-- README.md
|-- inventory/
|   |-- devices.csv
|   `-- device-metadata.yaml
|-- configs/
|   |-- cisco-ios/
|   |   `-- site-a/
|   |       |-- nyc-core-01/
|   |       `-- nyc-core-02/
|   `-- juniper-junos/
|       `-- site-a/
|           `-- lon-edge-01/
|-- templates/
|   |-- base/
|   `-- device-role/
|-- backups/
|   `-- sanitized/
|-- change-logs/
`-- scripts/
```

## Naming Standards

Use predictable names so files stay easy to search and sort.

- Device name format: `<site>-<role>-<number>`
- Use lowercase letters, numbers, and hyphens only
- Keep vendor and operating system names consistent

Examples:

- `nyc-core-01`
- `nyc-core-02`
- `lon-edge-01`

Recommended file names inside each device folder:

- `running-config.txt`
- `intended-config.txt`
- `notes.md`
- `prechange-config.txt`
- `postchange-config.txt`

## Documentation Expectations

Each device folder should include:

- A sanitized config snapshot
- A short `notes.md` file describing the device role and key features
- Optional intended-state or baseline config if you want to show design intent

## Security Policy

Never commit raw production configurations to a public repository.

Remove or replace:

- Passwords and secrets
- SNMP communities
- API tokens
- VPN keys and certificates
- Public IP addresses when sensitive
- Internal hostnames that identify customers or sites
- Email addresses, usernames, and phone numbers

Use placeholders such as:

- `<redacted>`
- `<site-a-public-ip>`
- `<bgp-peer-ip>`
- `<admin-user>`

All sample configs in this repository are sanitized placeholders.

## Suggested Git Workflow

1. Create a branch for each logical change.
2. Update config files and related documentation together.
3. Review the diff before committing.
4. Use clear commit messages.
5. Open a pull request if collaborating with others.

Example branch names:

- `feature/add-junos-lab-configs`
- `fix/remove-secrets-from-ios-configs`
- `docs/update-topology-notes`

## Commit Message Standard

Use this format:

```text
type: short summary
```

Examples:

- `feat: add sanitized cisco ios core configs`
- `docs: document site-a routing overview`
- `fix: remove snmp community from sample config`
- `chore: add gitignore and contribution guide`

## Recommended Next Steps

1. Initialize this folder as a Git repository.
2. Replace the sample configs with your own sanitized examples.
3. Add topology diagrams under `docs/topology/`.
4. Update the inventory files with your devices.
5. Add secret scanning before publishing.

## Optional Tooling

- `gitleaks` or `trufflehog` for secret scanning
- `pre-commit` for automated checks
- Ansible, Nornir, or simple scripts for collecting and sanitizing backups

## License

This starter includes the MIT License so you can publish it easily. Change it if needed.
