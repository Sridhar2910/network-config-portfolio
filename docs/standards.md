# Repository Standards

## Folder Rules

- Group configs by vendor or operating system first
- Group devices by site under each vendor
- Keep one folder per device
- Store supporting notes with the device config

## File Rules

- Use plain text for configs when possible
- Use Markdown for notes and change documentation
- Keep file names lowercase and descriptive

## Config Publishing Rules

- Sanitize every config before commit
- Preserve enough detail to show design intent
- Replace real values with consistent placeholders
- Add a note if a config is based on production, lab, or template data

## Change Tracking Rules

- Record major changes in `change-logs/`
- Include date, reason, affected devices, and validation notes
- Keep config and documentation changes in the same commit when they belong together
