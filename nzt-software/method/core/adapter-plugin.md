## Host: the nzt-software plugin (Claude Code or Codex)

- **This skill is NZT's kernel.** It stays in context once loaded. If the conversation was
  compacted and these rules are no longer in front of you, load `nzt-software:nzt` again first.
- Wherever NZT says to load `nzt` — starting, resuming, an unclear phase — it is already
  loaded: read `references/entry.md` in this skill's folder and follow it.
- NZT's skills and subagents come from the plugin `nzt-software`, without their `nzt-`
  prefix. Wherever NZT names a skill or subagent `nzt-<x>`, load `nzt-software:<x>`
  (`nzt-build` is `nzt-software:build`, `nzt-explorer` is `nzt-software:explorer`); a
  reference name like `nzt-verify-performance` is read in `nzt-software:verify`.
- A skill's content stays in context once loaded.
- Plan mode and its approval prompt do not replace `Plan/state.json`; the plan has to
  survive the session and stay editable by the user.

**In Claude Code**
- Load a skill with the Skill tool. The user invokes one as `/nzt-software:<name>`.
- The question tool is `AskUserQuestion`: 1–4 questions a call, 2–4 options each, Other added.
- When a hook says a compaction is coming, update `Plan/state.json` with where the unit
  stands (what is done, what is left), then go on: it is not a unit stop.
- Clearing the session is `/clear`. With no usage signal, point the user at `/context`,
  which prints it.

**In Codex**
- Load a skill by reading its `SKILL.md` in this plugin's `skills/<x>/` folder, next to this
  skill's. The user invokes one as `$nzt-software:<name>`.
- The plugin brings no subagents in Codex: delegation runs in this conversation.
- The question tool is `request_user_input`, only in Plan mode or behind its flag; else the block.
- The project's `AGENTS.md` files still apply alongside these rules.
- Clearing means starting a fresh session; only `Plan/state.json` carries over.
