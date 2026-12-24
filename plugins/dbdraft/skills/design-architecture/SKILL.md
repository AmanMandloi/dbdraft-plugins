---
name: design-architecture
description: Design a system or data-platform architecture as a DBDraft ArchML diagram (services, queues, caches, databases, search and warehouses), validate and save it, and optionally simulate it under load to find bottlenecks. Use when the user asks for a system design, architecture diagram, data flow, or capacity and bottleneck analysis.
---

# Design an architecture in DBDraft

ArchML describes components (clients, gateways, services, queues, caches, databases, search, warehouses, storage) and the flows between them. DBDraft renders it and can simulate traffic through it.

## Before you start

- If the DBDraft tools are not available, tell the user to connect the plugin (in Claude Code: run `/mcp` and sign in to `dbdraft`; in ChatGPT or Codex: connect DBDraft from the plugin page). Every DBDraft plan works, including Free; each plan has a monthly limit on tool calls (https://dbdraft.dev/pricing).

## Steps

1. Call `get_language_reference` with `{ "syntax": "archml" }` and follow it exactly.
2. Optional: `list_templates` with ArchML templates for a close starting point.
3. Draft the architecture: group components by tier, name the technologies, and give each flow a direction and purpose. Include capacity attributes (throughput, replicas, latency) where the reference supports them, so simulation is meaningful.
4. Call `validate_source` until it reports no errors.
5. Save with `create_diagram` (after `list_workspaces`), or `get_diagram` then `update_diagram` for an existing one.
6. If the user cares about scale, add a simulation block with the target load to the source (see the language reference), save it, then call `simulate_architecture` with the `diagram_id` (and the `scenario` name if there are several). Explain the result in plain words: the bottleneck, what saturates first, and one or two concrete fixes. Apply the fixes to the diagram only if the user agrees.
7. Reply with the diagram URL and a short walkthrough of the request path and the main trade-offs.

## Good practice

- Prefer the simplest design that meets the stated load; say where it would need to change at 10× the load.
- Call out single points of failure and data-consistency boundaries.
- Simulation needs the plan's simulation feature; if a tool says it is not included, pass that message on with the upgrade link.
