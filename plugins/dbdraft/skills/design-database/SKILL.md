---
name: design-database
description: Design or change a database schema as a DBDraft diagram (relational DBML, MongoDB DocML, Elasticsearch/OpenSearch SearchML or warehouse DWML), validate it and save it so the user gets a link to the rendered diagram. Use when the user asks to design, model, draw, document or update a database schema, ERD, tables, collections or indexes.
---

# Design a database in DBDraft

DBDraft stores schemas as code and renders them as diagrams. Use the `dbdraft` MCP tools; never guess the syntax.

## Before you start

- If the DBDraft tools are not available, tell the user to connect the plugin (in Claude Code: run `/mcp` and sign in to `dbdraft`; in ChatGPT or Codex: connect DBDraft from the plugin page). Every DBDraft plan works, including Free; each plan has a monthly limit on tool calls (https://dbdraft.dev/pricing).
- Pick the language from the target system:
  - relational (PostgreSQL, MySQL, SQL Server, SQLite, …) → `dbml`
  - document (MongoDB, DynamoDB, Firestore, …) → `docml`
  - search (Elasticsearch, OpenSearch) → `searchml`
  - warehouse (BigQuery, Snowflake, Redshift, ClickHouse, …) → `dwml`
  - a whole system of services and data stores → use the `design-architecture` skill instead.

## Steps

1. Call `get_language_reference` once for the chosen language and follow it exactly.
2. Optional: `list_templates` / `get_template` for a starting point close to the domain.
3. Draft the full schema: primary keys, foreign keys / references, sensible types, `not null`, unique constraints and the indexes the main queries need. Add short notes on non-obvious columns.
4. Call `validate_source` and fix every error it lists. Repeat until it reports none.
5. Save it:
   - new diagram → `list_workspaces` (ask which one if there are several), then `create_diagram`;
   - existing diagram → `list_diagrams` / `get_diagram` first, edit the current source, then `update_diagram`.
6. Reply with the diagram URL the tool returned and a short summary of the design decisions (tables, key relationships, indexes, anything you assumed).

## Good practice

- Ask one short question only when a choice changes the design a lot (for example multi-tenant or not). Otherwise state the assumption and proceed.
- Keep names consistent (snake_case tables and columns unless the user's existing schema differs).
- For changes to an existing schema, change only what was asked and mention what else you noticed.
- `export_source` gives SQL DDL or code (for example Prisma, SQLAlchemy) when the user asks for it.
