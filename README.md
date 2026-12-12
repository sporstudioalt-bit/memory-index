# memory-index plugin

Auto-summarized index of saved memory blocks: **names + one-line briefs
first, full block only on a clear match.** Saving stays automatic
(`remember` / `memory_write`); reading is manual and on demand.

## Layout

```
memory-index-plugin/
├── .claude-plugin/plugin.json   # manifest (name, description, version)
├── skills/memory-index/SKILL.md # self-announcing skill — tells the AI this exists
├── hooks/hooks.json             # SessionStart hook (startup|clear|compact|resume)
├── hooks/run-hook.sh            # hook shim — rebuilds the index at session start
├── scripts/build-index.py       # builds .harness/memory-index.md
└── memories.json                # universal-memory rows (id/title/brief/keywords)
```

## How it works

1. **Session start / on demand** — the hook (or the agent, following the
   skill) rebuilds `.harness/memory-index.md` from `.harness/memory.md`,
   `.harness/memory/*.md`, and `memories.json`.
2. **Read** — the agent scans the index table (block name, ID, ~140-char
   brief, scope, keywords). Only a clear title/brief/keyword match earns
   a full pull: `recall(memory_id="...")` for universal memories,
   `memory_read(topic="...")` for workspace topics.
3. **Write** — after any `remember`/`memory_write`, the agent adds or
   updates the index row in the same turn (title, ID, brief ≤140 chars,
   keywords 3–6). Full text is never copied into the index, and
   secret-bearing briefs are dropped by the builder.

## Manual rebuild

```bash
python3 .harness/memory-index-plugin/scripts/build-index.py --workspace . --memories .harness/memory-index-plugin/memories.json
```

## Publishing / installing in AndroidHarness

The harness installs plugins from a GitHub repo, npm package, or
marketplace entry (`app_plugins inspect` → `install`). A local folder
cannot be installed directly — push this folder to a GitHub repo named
e.g. `memory-index`, then ask the agent to inspect and install it from
that repo. The `memory-index` skill is also creatable live with
`skill_manage`, so the AI knows the plugin exists even before install.

## Notes on this first version

- Universal (`remember`) memories are not files, so their index rows
  are maintained by the agent under the skill's Write protocol; only
  workspace topics are auto-scanned from disk.
- Summaries are extractive (first sentence, trimmed) plus agent-written
  briefs — no LLM call, no network, works offline.
