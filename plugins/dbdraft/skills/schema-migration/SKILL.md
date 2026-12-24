---
name: schema-migration
description: Review what changed in a DBDraft relational (DBML) or warehouse (DWML) schema between saved versions and generate the SQL migration (ALTER script) for PostgreSQL, MySQL or SQL Server, with warnings for destructive or locking steps. Use when the user asks what changed in a schema, wants a migration, or wants a schema change reviewed before it ships.
---

# Review a schema change and write the migration

## Before you start

- If the DBDraft tools are not available, tell the user to connect the plugin (in Claude Code: run `/mcp` and sign in to `dbdraft`; in ChatGPT or Codex: connect DBDraft from the plugin page). Every DBDraft plan works, including Free; each plan has a monthly limit on tool calls (https://dbdraft.dev/pricing).

## Steps

1. Find the diagram: `list_diagrams` (filter with `q` or `syntax: "dbml"`), or take the id from a DBDraft URL (`/d/<id>`).
2. If the user describes a change that is not saved yet: `get_diagram`, apply the change, `validate_source`, then `update_diagram`. Saving creates the new version to compare against.
3. Call `diff_versions` to see what changed (between two versions the user names, or since the last saved version).
4. Call `generate_migration` with `from` and `to` (for example `"v3"` and `"current"`) and the `dialect`: `postgres`, `mysql` or `mssql`. For PostgreSQL tables with live traffic, pass `concurrently: true` so index changes don't block writes.
5. Reply with:
   - a plain-language summary of the change;
   - the migration script in a code block;
   - every warning the tool returned, explained: data loss (dropped columns or tables, narrowing types), long locks on large tables, and new `NOT NULL` columns that need a default or a backfill;
   - a safer rollout when a step is risky (for example add the column nullable, backfill, then add the constraint).

## Good practice

- Never present a destructive migration without its warning.
- Version history needs the plan's version-history feature; if a tool says it is not included, pass that message on with the upgrade link.
