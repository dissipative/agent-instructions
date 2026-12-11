# Agent Instructions

Global instructions for AI coding agents: [Claude Code](https://docs.claude.com/en/docs/claude-code)
and [Codex](https://github.com/openai/codex). One file, `AGENTS.md`, gives both agents the
same rules in every project.

## Contents

`AGENTS.md` has six sections:

| Section | What it controls |
|---|---|
| Shell Commands — RTK | The agent prefixes shell commands with `rtk` to cut token use. |
| Cross-Repository Work | The agent reads the rules of each project before it touches its code. |
| Technical Writing Style | All prose follows ASD-STE100 Simplified Technical English. |
| Git Commits and Pull Requests | Commit subject format, message body, no tool attribution. |
| Chat Answers | Answer first, size the answer to the question, show the state at the end. |
| Explanations | Explain the mechanism before a fix, with exact names and real numbers. |

## Precedence

Rules apply in this order, from strongest to weakest:

1. The `CLAUDE.md`, `CLAUDE.local.md` or `AGENTS.md` of a project.
2. This global `AGENTS.md`.
3. The default behavior of the agent or the app.

## Install

1. Clone the repository to any folder, and go into it:

   ```bash
   git clone <repository-url> agent-instructions
   ```

   ```bash
   cd agent-instructions
   ```

2. Run the install script:

   ```bash
   ./install.sh
   ```

The script finds its own folder and links the `AGENTS.md` from that folder. Keep the clone in
place after the install: if you move or delete it, the links break. The script links `AGENTS.md` to `~/.claude/CLAUDE.md` and `~/.codex/AGENTS.md`. If a file already
exists at a target, the script moves it to `<target>.bak.<timestamp>` first. You can run the script
again safely. It does not change a correct link.

Edit `AGENTS.md` in the repository. Both agents read the change at the start of the next session.

## Requirements

The RTK section needs [RTK](https://www.rtk-ai.app/) on the `PATH`. If you do not use RTK,
delete that section.

## Customize

Fork the repository and change the rules to match your work. Keep rules that apply only to one
project in the `CLAUDE.md` or `AGENTS.md` of that project, not in this file.

## License

[MIT](LICENSE)
