# DBDraft plugin

Design databases and system architectures as code with [DBDraft](https://dbdraft.dev), right from Claude Code, Codex or ChatGPT. Ask for a schema or an architecture and get a validated, saved diagram you can open, share and keep editing.

## What it adds

- **The DBDraft MCP server** (`https://dbdraft.dev/mcp`): 15 tools to list, read, create and update diagrams, validate and convert source, export DDL and code, diff versions, generate SQL migrations, simulate architectures and query generated sample data.
- **Three skills**:
  - `design-database`: relational (DBML), MongoDB (DocML), Elasticsearch/OpenSearch (SearchML) and warehouse (DWML) schemas.
  - `design-architecture`: whole-system architectures (ArchML), with load simulation.
  - `schema-migration`: what changed between versions, and the ALTER script for PostgreSQL, MySQL or SQL Server with warnings for risky steps.

## Setup

1. You need a DBDraft account. Every plan works, including **Free**; each plan has a monthly limit on tool calls. See [pricing](https://dbdraft.dev/pricing).
2. Install the plugin and sign in:
   - **Claude Code:** run `claude plugin marketplace add AmanMandloi/dbdraft-plugins`, then `claude plugin install dbdraft@dbdraft`. In a session, run `/mcp`, pick `dbdraft` and sign in in the browser.
   - **Codex:** run `codex plugin marketplace add AmanMandloi/dbdraft-plugins`, then `codex plugin add dbdraft@dbdraft`. If you aren't asked to sign in, run `codex mcp login dbdraft`.

   Sign-in uses OAuth; no API key is needed. You choose the workspace and whether the assistant may write.
3. Try: "Use DBDraft to design a database schema for a food delivery app."

Every tool call counts toward your workspace's monthly MCP quota.

## Links

- Docs: https://dbdraft.dev/docs/mcp
- Privacy: https://dbdraft.dev/privacy
- Terms: https://dbdraft.dev/terms
- Support: https://dbdraft.dev/contact
