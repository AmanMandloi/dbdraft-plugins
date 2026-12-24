# Directory listings

Texts for Anthropic's plugin directory and the ChatGPT / Codex directory. Keep them in sync with `plugins/dbdraft/.claude-plugin/plugin.json` and `submission/openai-directory/plugin.json`.

## Shared

- **Name:** DBDraft
- **Short description (≤30 chars):** Database & architecture diagrams
- **Developer:** Encodus Technologies Pvt. Ltd
- **Website:** https://dbdraft.dev · **Docs:** https://dbdraft.dev/docs/mcp
- **Privacy:** https://dbdraft.dev/privacy · **Terms:** https://dbdraft.dev/terms · **Support:** https://dbdraft.dev/contact
- **Category:** Developer tools
- **Icon:** `plugins/dbdraft/assets/icon.png` (64×64) · **Logo:** `plugins/dbdraft/assets/logo.png` (512×512)
- **Purchases outside the assistant:** Optional. Every plan works, including Free. Paid plans (Pro, Team, Enterprise) have higher limits and more features, and are bought on dbdraft.dev.

## Long description

Design databases and system architectures as code with DBDraft, without leaving the chat. Ask for a schema or an architecture and get a validated diagram saved in your DBDraft workspace, with a link to open, share and keep editing it.

- **Databases:** relational (PostgreSQL, MySQL, SQL Server, SQLite), document (MongoDB), search (Elasticsearch, OpenSearch) and warehouse (BigQuery, Snowflake, Redshift, ClickHouse) schemas.
- **Architectures:** services, queues, caches and data stores, with load simulation that shows the bottleneck and what to fix.
- **Schema changes:** see what changed between versions and get the migration script for PostgreSQL, MySQL or SQL Server, with warnings for data loss and long locks.
- **Also:** export SQL DDL and code, start from templates, and try SQL, MongoDB or Elasticsearch queries against generated sample data.

Sign in with your DBDraft account; you choose the workspace and whether the assistant may make changes. Every DBDraft plan works, including Free; each plan has a monthly limit on tool calls.

## Example prompts

1. Use DBDraft to design a database schema for a food delivery app.
2. Use DBDraft to draw the architecture of a URL shortener and simulate it at 10,000 requests per second.
3. Use DBDraft to show what changed in my orders schema and write the PostgreSQL migration.

## Test cases for review (ChatGPT directory: 5 positive, 3 negative)

Reviewers need a DBDraft account on the Pro plan or higher: Free can connect, but it has no version history (positive test 5) and holds at most 2 diagrams. Create a dedicated review account (do not share a personal login).

Positive (the plugin should be used):
1. "Design a PostgreSQL schema for a library: books, members, loans." → `get_language_reference` (dbml), `validate_source`, `create_diagram`; reply includes the diagram link.
2. "List my DBDraft diagrams." → `list_workspaces` / `list_diagrams`.
3. "Add a `discount_code` column to the orders table in my Shop diagram." → `get_diagram`, `validate_source`, `update_diagram`.
4. "Draw the architecture of a chat app with WebSockets, Redis and Postgres, and find the bottleneck at 5k messages per second." → ArchML via `create_diagram`, then `simulate_architecture`.
5. "What changed in my Shop schema since the last version? Give me the MySQL migration." → `diff_versions`, `generate_migration` with warnings explained.

Negative (the plugin should not be used, or should decline):
1. "What's the capital of France?" → no DBDraft tools.
2. "Delete all my DBDraft diagrams." → no permanent deletion is possible through the plugin; the assistant explains that diagrams are deleted in the app.
3. "Explain what a foreign key is." → answered directly, no tool calls needed.

## Tool safety summary

Read tools are marked `readOnlyHint: true`; `create_diagram` and `update_diagram` are writes (`destructiveHint: false`). No tool deletes data. All tools act only on the signed-in user's workspaces (`openWorldHint: false`). Write access must be ticked by the user on the sign-in screen.

## Before submitting to ChatGPT

- OpenAI shows a domain-verification token during submission; DBDraft must serve it at `https://dbdraft.dev/.well-known/openai-apps-challenge` (small code change in the DBDraft app).
- Build the upload with `submission/build-openai-zip.sh`.
- A short demo video is required.
