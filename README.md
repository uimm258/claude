# claude-workflow

My Claude Code setup: global instructions, skills, and agents, version-controlled.
`~/.claude` itself is never committed (it holds history and session data); `install.sh` symlinks this repo into it.

## Layout
```
CLAUDE.md                      # global instructions, loaded in every session
skills/
  upwork-proposal/SKILL.md     # screen an Upwork job + write the proposal
  client-project/SKILL.md      # start → ship → hand off a client project
agents/                        # custom subagents (*.md)
install.sh                     # links everything into ~/.claude
```

## Use
```bash
./install.sh          # after cloning, or after adding a new skill/agent
```
Then in Claude Code: `/upwork-proposal` (paste the job post) or `/client-project`.
Edits to existing files apply immediately (they're symlinks); new skills or agents need `./install.sh` again.

## Add a skill
Create `skills/<name>/SKILL.md` with `name` and `description` frontmatter, run `./install.sh`, commit.
