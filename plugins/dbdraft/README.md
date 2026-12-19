# DBDraft plugin

Design databases and system architectures as code with [DBDraft](https://dbdraft.dev), right from Claude Code, Codex or ChatGPT. Ask for a schema or an architecture and get a validated, saved diagram you can open, share and keep editing.

## What it adds

- **The DBDraft MCP server** (`https://dbdraft.dev/mcp`): 15 tools to list, read, create and update diagrams, validate and convert source, export DDL and code, diff versions, generate SQL migrations, simulate architectures and query generated sample data.
- **Three skills**:
  - `design-database`: relational (DBML), MongoDB (DocML), Elasticsearch/OpenSearch (SearchML) and warehouse (DWML) schemas.
  - `design-architecture`: whole-system architectures (ArchML), with load simulation.
  - `schema-migration`: what changed between versions, and the ALTER script for PostgreSQL, MySQL or SQL Server with warnings for risky steps.

## Setup

1. You need a DBDraft account on the **Pro, Team or Enterprise** plan (AI tool access isn't included in Free). See [pricing](https://dbdraft.dev/pricing).
2. Install the plugin. In Claude Code: `/plugin install dbdraft --marketplace AmanMandloi/dbdraft-plugins`. In Codex: `codex plugin marketplace add AmanMandloi/dbdraft-plugins`, then install DBDraft from `/plugins`. Sign in when asked. In Claude Code, run `/mcp`, pick `dbdraft` and sign in in the browser. Sign-in uses OAuth; no API key is needed. You choose the workspace and whether the assistant may write.
3. Try: "Use DBDraft to design a database schema for a food delivery app."

Every tool call counts toward your workspace's monthly MCP quota.

## Links

- Docs: https://dbdraft.dev/docs/mcp
- Privacy: https://dbdraft.dev/privacy
- Terms: https://dbdraft.dev/terms
- Support: https://dbdraft.dev/contact
