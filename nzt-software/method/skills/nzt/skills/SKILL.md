---
name: nzt-skills
description: Creates, changes or audits a skill and its reference files against skill-authoring best practices. Use when creating, changing or auditing a skill, this one included.
---

# Skills — create, change or audit a skill

Creates, changes or audits a skill so it stays useful and easy to maintain. The rules follow
Anthropic's official guide, *Skill authoring best practices*; when in doubt, read that
source again.

## Rules

Every skill meets all of them; each miss is a finding.

1. **Generic.** It serves any case of its kind. What is particular (project names, paths,
   people, fixed values) comes in as data that is asked for or read, never written in the
   skill, unless the skill is about exactly that.
2. **No redundancy.** Each idea is said once, in one place. Remove what the agent already
   does without being told (the documentation of a bundled tool), what repeats another
   skill (name that skill instead) and what changes no action.
3. **Simple steps.** The body is a numbered list: each step is one action, starts with a
   verb and can be checked as done. A step that needs "and also" is two.
4. **Loaded on demand.** `SKILL.md` is the index; the detail goes in reference files, one
   per moment it is needed (a task, a domain, a technology), and the index says when to
   read each one.
5. **References one level deep.** Every reference file is named from `SKILL.md`; a
   reference never sends to read another. What a task needs together is listed in the
   same row of the index.
6. **Sizes.** `SKILL.md` under 500 lines; a reference over 100 lines opens with the list of
   its sections.
7. **Examples only where the form cannot be deduced.** One concrete example for what is
   particular to the house; none for what the agent already writes well.
8. **Frontmatter.** `name` in lowercase and hyphens, up to 64 characters, without "claude"
   or "anthropic". `description` in third person, up to 1,024 characters: first what it does,
   with the terms that trigger it, then one short final sentence starting `Use when`.
   If the `description` contains `: ` (colon and space), it goes in double quotes;
   otherwise the frontmatter cannot be read.
9. **Consistent and stable.** One term per concept; nothing with an expiry date; paths
   with `/`.

## Steps

1. **Identify the mode**: create, change or audit.
2. **Read what exists**: the whole skill and its files; when creating, the neighbouring
   skills. If a neighbour already covers the purpose, the mode becomes change.
3. **Define the purpose in one sentence**: what it produces and when it is used. That
   sentence is the base of the `description`.
4. **Audit against the Rules**: list each finding with its line and the rule it breaks.
   In audit mode, deliver that list and end here.
5. **Write or fix** with this structure:
   - frontmatter (rule 8);
   - title and one or two sentences of purpose;
   - `## Rules`, only if several steps use the same criteria;
   - numbered `## Steps`;
   - `## Done when`: the observable closing condition.
6. **Repeat step 4** on the result until no finding is left.
7. **Test with at least three real cases** on the models it will be used with; what fails
   goes back to step 5. Without running them, report it as untested.
8. **Report** what changed, what was tested and which findings stayed open by the
   person's decision.

## Done when

The skill has no findings and its cases passed, or it was said they were not tested; in
audit mode, the person has the list of findings with line and rule.
