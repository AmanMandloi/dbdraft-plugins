# DBDraft plugins

Official plugins for [DBDraft](https://dbdraft.dev): design databases and system architectures as code, rendered as diagrams, from your AI assistant.

One plugin, [`plugins/dbdraft`](plugins/dbdraft), works in **Claude Code** and in **OpenAI Codex / ChatGPT**. It connects to DBDraft's MCP server and adds skills for designing schemas, designing architectures and writing migrations. See its [README](plugins/dbdraft/README.md) for what it does.

> Works with every DBDraft plan, including **Free**. Each plan has a monthly limit on tool calls. [Pricing](https://dbdraft.dev/pricing)

## Install in Claude Code

```bash
claude plugin marketplace add AmanMandloi/dbdraft-plugins
claude plugin install dbdraft@dbdraft
```

Or, inside a session: `/plugin marketplace add AmanMandloi/dbdraft-plugins`, then `/plugin install dbdraft@dbdraft`. Then run `/mcp`, pick `dbdraft` and sign in.

## Install in Codex

```bash
codex plugin marketplace add AmanMandloi/dbdraft-plugins
codex plugin add dbdraft@dbdraft
```

If you aren't asked to sign in, run `codex mcp login dbdraft`.

In the ChatGPT desktop app, you can install **DBDraft** from the Plugins Directory after adding the marketplace.

## Other clients

Any MCP client can connect directly to `https://dbdraft.dev/mcp` (OAuth sign-in, or an API key). Setup for claude.ai, ChatGPT, Cursor and VS Code: https://dbdraft.dev/docs/mcp

## Layout

| Path | For |
| --- | --- |
| `.claude-plugin/marketplace.json` | Claude Code marketplace |
| `.agents/plugins/marketplace.json` | Codex marketplace |
| `plugins/dbdraft/.claude-plugin/plugin.json` | Claude Code plugin manifest |
| `plugins/dbdraft/.codex-plugin/plugin.json` | Codex plugin manifest |
| `plugins/dbdraft/.mcp.json` | The DBDraft MCP server, shared by both |
| `plugins/dbdraft/skills/` | Skills, shared by both |
| `submission/openai-directory/` | Manifests for the ChatGPT / Codex directory (OAuth details); `submission/build-openai-zip.sh` builds the upload ZIP into `dist/` |

## Privacy and support

[Privacy policy](https://dbdraft.dev/privacy) · [Terms](https://dbdraft.dev/terms) · [Contact](https://dbdraft.dev/contact)

© Encodus Technologies Pvt. Ltd. Licensed under the MIT License.
