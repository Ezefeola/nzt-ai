#!/bin/sh
# Save the state before an automatic compaction, and resume from it afterwards.
#
#   compact.sh <event> <state file> <skill>
#     event       pre-compact | post-tool | stop | session-compact
#     state file  the method's state, relative to the project (Plan/state.md, Plan/state.json)
#     skill       the skill to load again after compacting (nzt, nzt-software:nzt)
#
# The threshold is Claude Code's own (the Context menu, `autoCompactWindow`): this script
# never measures the context. When Claude Code is about to compact on its own, PreCompact
# blocks it once and leaves a mark; the next tool result or the end of the turn tells the
# agent to write the state; writing the state file clears the way, and the next attempt
# compacts. After compacting, SessionStart tells the agent to load the skill and read the
# state. It holds compaction only in the main conversation and only where the state file
# exists; without one it only tells the summary what to keep and the agent what to reload.
# NZT_COMPACT_GUARD=off (in the `env` of settings.json) turns it off.
#
# The same file lives in nzt-method/plugin/hooks/ and nzt-software/method/hooks/: change both.
# POSIX sh, no jq: it runs in Git Bash on Windows and in sh on macOS and Linux.

event="$1"
state="$2"
skill="$3"
max_blocks=3

[ "$NZT_COMPACT_GUARD" = "off" ] && exit 0

input="$(cat | tr -d '\r\n')"

# field <name>: a string field of the hook input, or nothing
field() {
  printf '%s' "$input" | sed -n "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p" | head -1
}
# slashes: JSON-escaped Windows backslashes to forward slashes
slashes() {
  sed 's/\\\\/\//g; s/\\/\//g'
}

# has <name> <value pattern>: the input has that field with that value
has() {
  printf '%s' "$input" | grep -q "\"$1\"[[:space:]]*:[[:space:]]*$2"
}

# Subagents compact on their own; their state is the brief they got and what they report.
has agent_id '"[^"]' && exit 0

project="${CLAUDE_PROJECT_DIR:-$(field cwd | slashes)}"

# Without a state file (a direct task, or another method's project) nothing is held: the
# summary is told what to keep, and the agent to load the skill again if it was using it.
if [ -z "$project" ] || [ ! -f "$project/$state" ]; then
  case "$event" in
    pre-compact)
      echo "When summarizing, keep: the task in progress and what is left of it, what the person asked for in their own words, decisions of this session, and files changed."
      ;;
    session-compact)
      echo "This conversation was just compacted. If this session was working with the $skill skill, load it again before going on."
      ;;
  esac
  exit 0
fi

session="$(field session_id | tr -cd 'A-Za-z0-9_-')"
[ -n "$session" ] || exit 0
marks="${CLAUDE_PLUGIN_DATA:-${TMPDIR:-/tmp}}/compact-guard/$session"

save_now="Context compaction is about to happen: this session reached the threshold set for it. Before anything else, update $state as the method says: the unit in progress, what is done, what is left, the next step, and any decision of this session not written yet. Then go on with the work. Do not mention this to the person unless they ask."

summary="When summarizing, keep: the unit or step in progress and what is left of it, decisions of this session, and files changed. The work's state is in $state: after compacting, the agent loads the $skill skill again and reads it before going on."

case "$event" in
  pre-compact)
    trigger="$(field trigger)"
    if [ "$trigger" = "auto" ] && [ ! -f "$marks/saved" ]; then
      mkdir -p "$marks"
      blocks="$(cat "$marks/pending" 2>/dev/null || echo 0)"
      if [ "$blocks" -lt "$max_blocks" ]; then
        echo $((blocks + 1)) > "$marks/pending"
        rm -f "$marks/warned"
        echo "Compaction held until $state is updated." >&2
        exit 2
      fi
    fi
    rm -rf "$marks"
    printf '%s\n' "$summary"
    ;;

  post-tool)
    [ -f "$marks/pending" ] || exit 0
    [ -f "$marks/saved" ] && exit 0
    case "$(field tool_name)" in
      Write|Edit|MultiEdit|NotebookEdit)
        case "$(field file_path | slashes)" in
          */"$state")
            : > "$marks/saved"
            exit 0
            ;;
        esac
        ;;
    esac
    [ -f "$marks/warned" ] && exit 0
    : > "$marks/warned"
    printf '{"hookSpecificOutput":{"hookEventName":"PostToolUse","additionalContext":"%s"}}\n' "$save_now"
    ;;

  stop)
    [ -f "$marks/pending" ] || exit 0
    [ -f "$marks/saved" ] && exit 0
    has stop_hook_active true && exit 0
    echo "$save_now" >&2
    exit 2
    ;;

  session-compact)
    rm -rf "$marks"
    echo "This conversation was just compacted. Load the $skill skill again and read $state. Then load again the skills the current unit uses (the router of its phase, and the ones that router loads for its work) and read again the references it uses: references do not survive compaction. Continue from where the state says the work is. Do not ask the person for anything the state already answers."
    ;;
esac
exit 0
