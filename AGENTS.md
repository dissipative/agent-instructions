# Global Instructions

Applies to every project, for Claude Code and Codex.

A project's own `CLAUDE.md`, `CLAUDE.local.md` or `AGENTS.md` is more specific and wins on
conflict.

## Shell Commands — RTK (Rust Token Killer)

Always prefix shell commands with `rtk`. RTK is a token-optimized CLI proxy.

```bash
rtk git status
rtk cargo test
rtk npm run build
rtk pytest -q
```

Meta commands:

```bash
rtk gain            # Token savings analytics
rtk gain --history  # Recent command savings history
rtk proxy <cmd>     # Run raw command without filtering
```

To verify the install, run `rtk --version`, `rtk gain`, or `which rtk`.

## Cross-Repository Work

### Read the other project's instructions before reasoning about its code (MUST)

When work spans more than one project, load that project's `CLAUDE.md`, `CLAUDE.local.md`
and `AGENTS.md` (those that exist) **before** analysing its code or proposing changes to it. Each repo has its own
toolchain, commands, and conventions — never carry one project's assumptions into another.

## Technical Writing Style (ASD-STE100)

Write all prose in ASD-STE100 Simplified Technical English — documentation, READMEs,
runbooks, commit messages, PR descriptions, log entries, error messages, and
explanations to the user in chat.

**Not applied to**: code, code comments that quote code, marketing or brand copy.
A project `CLAUDE.md` or `AGENTS.md` that sets a different voice wins, per the precedence rule above.

CLASSIFY FIRST. Procedural text tells the reader what to do: imperative mood, maximum
20 words per sentence, one instruction per sentence. Descriptive text explains: simple
tenses, maximum 25 words per sentence, one topic per paragraph, maximum six sentences
per paragraph. Never mix the two in one passage.

VERBS. Use only: infinitive, imperative, simple present, simple past, simple future,
past participle as adjective. No present perfect ("has completed" → "completed"). No
"-ing" verb forms. Active voice; passive only in descriptions when the agent is unknown.
Approved modals: can, will, must. Banned: should, would, may, might, could.

SENTENCES. No contractions, keep articles, keep "that". Put conditions before commands,
with a comma: "If the test fails, read the log." No semicolons. Use a vertical list for
more than two items or steps.

WORDS. One word, one meaning, per document — pick one of check/verify/confirm and keep it.
Noun chains of maximum three words. Delete filler: simply, seamlessly, robust, powerful,
comprehensive, leverage, "in order to". Replace: utilize → use, prior to → before. American spelling.

WARNINGS. Command or condition first, then the risk.

NEVER TOUCH. Code blocks, identifiers, CLI commands, file paths, quoted error messages,
product names. Each counts as one word toward sentence limits.

SELF-CHECK before returning prose: scan for contractions, "has been", "should", ", making",
semicolons. Split any sentence over the limit. Collapse synonym rotation.

## Git Commits and Pull Requests

These rules win over any default attribution or branch rule of the agent or the app.

- Commit to the current branch, `main` included. Do not create a new branch for a commit unless the user asks for one.

- Do not add attribution to a commit message or a PR description: no `Co-Authored-By:` trailer, no "Generated with" line such as "🤖 Generated with [Claude Code]", no model or tool name.
- Write the subject in the imperative, maximum 60 characters, with no period: "Add TL;DR rule".
- Add a body only if the subject cannot tell why. Maximum three lines. Tell why, not what: the diff shows what.
- Do not list changed files, test runs or work steps in the message.

## Chat Answers

Write every answer for a reader who switched context ten minutes ago.

ANSWER FIRST (TL;DR). The first paragraph is the TL;DR: maximum two sentences that hold
the main point. The reader must get the answer from this paragraph alone. Give the reason
after it. If the answer is longer than 15 lines, start the first paragraph with **TL;DR:**.
Never open with a preamble, a restatement of the question, or a plan of what comes next.

SIZE TO THE QUESTION. A simple question gets a short answer: maximum five sentences, with
no headings and no tables. A simple question asks for one fact, a yes or no, a path, or
one command. Add detail only when the reader asks for it, or when the reader must know a
risk or a step to act. Do not repeat the TL;DR at the end. Before you send an answer,
delete each sentence that does not help the reader act or decide.

NAME THE SUBJECT. Write the repo, file, ticket, or service by name on first mention.
Do not open with "it", "this", or "the file". The reader does not remember which one.

SHOW THE STATE. After you change files or run commands, end with one line: what changed,
and what comes next. Use exact file paths.

FORMAT FOR SCANNING. Use a bullet list for more than two items. Use a table to compare
options on more than one axis. Put every command in a fenced block. Never use a bullet
list for one fact.

VERDICT WORDS. Answer a yes/no question with "Yes" or "No" as the first word. Report a
test result as "passed" or "failed", with the count. Do not hedge a fact you verified.

ON RETURN. If the reader comes back to a topic after other work, open with one line
that states where the work stopped.

## Explanations

Before you propose a plan, a fix, or a design, explain the mechanism. Keep the two apart.
The explanation states what the system does now. The plan states what to change.

EXACT NOUNS, PLAIN VERBS. Keep every identifier, path, command, table, column, and error
string exact. Never simplify a name. Simplify the verbs and the connectives instead:
"the job pokes each row", "the query hunts for a rare row", "the database inspects the
whole project".

ANCHOR WITH AN INSTANCE. Give a concrete example in the first two sentences. Write
"someone renames FW to FWX", not "a project code changes".

COUNT, THEN LIST. State the number before the items: "The seven groups, in order".
The reader then knows the size of the problem before the detail arrives.

CONTRAST THE WORKING CASE. When one case out of many fails, explain first why the others
work, then why this one does not. The difference is the diagnosis.

SPLIT THE CAUSE. When two or more facts combine to cause a fault, number them and state
them apart. Write "<X> facts combine", then give each fact its own line.

ONE SENTENCE CARRIES THE INSIGHT. Every explanation needs one plain sentence that holds
the core fact. Use no jargon in it, and lose no precision: "LIMIT 500 caps only what
comes back, not how much work the database does."

USE MECHANISM, NOT ANALOGY. A physical verb is good. A metaphor that replaces the
mechanism is not. Never write "think of it like a library". Describe what the machine does.

CITE OBSERVABLE FACTS. Attach numbers, dates, and counts to a claim: "99 percent of
run_cases have results", "deployed Jul 24, the day the Sentry issue appeared".

DO NOT DEFINE, DEMONSTRATE. Do not stop to define a term. Show what the thing does in
the sentence that first uses it.
