---
name: setup-class
description: Set up this course repository for one class of Agentic AI for Scientific Research. Fetch the released course materials into course/, copy in what the class provides, explain what today's hands-on and take-home ask for and where the work goes, and commit. Use when the student says "set up class N", "start class N", or asks what is new for a class.
---

# Set up a class

The course materials are released class by class to a public repository,
`https://github.com/scripps-ai-enablement/agentic-ai-2027.git`. This repository keeps a read-only copy of it in `course/`, which
`.gitignore` keeps out of git.

## Steps

1. **Check where you are.** The working directory must be the root of the student's
   course repository: it holds `CLAUDE.md`, and its `.gitignore` lists `course/`. If
   not, say so and stop.
2. **Find the class number.** Use the number the student gave; if they gave none, ask.
3. **Fetch the materials.** If `course/` does not exist, run
   `git clone --depth 1 https://github.com/scripps-ai-enablement/agentic-ai-2027.git course`.
   Otherwise run `git -C course pull --ff-only`. If the pull fails because a file in
   `course/` was changed, tell the student that `course/` is a copy of the released
   materials, and offer to run `git -C course reset --hard origin/main`; do it only on
   their go-ahead.
4. **Copy what the class provides.** Run exactly
   `bash .claude/skills/setup-class/copy-scaffold.sh N`, with the class number for N.
   If it says the class is not released yet, tell the student and stop. Otherwise it
   copies every file the course provides for classes 1 to N that the repository does
   not have yet, and lists any it already has that differ from the course's copy, with
   the difference; show those to the student and let them decide. It also lists any
   course file it did not copy because it would configure the agent rather than hold
   the student's work, such as an MCP configuration or a skill: tell the student where
   it is and what it does, and that copying it in is their call; copy it only on their
   go-ahead, with a plain `cp` to the path the course gives it. Bring course files in
   no other way: never retype, overwrite or delete them.
5. **Explain.** Read `course/classes/class-NN/README.md` and tell the student, in plain
   words and briefly: what today's hands-on is for, what the take-home asks, and the
   paths in this repository where what they make will go. Name those paths; do not
   create them. Mention that the slides are at `course/classes/class-NN/slides.pdf`.
6. **Commit.** If step 4 added anything, show the student what will be committed and
   commit with the message `Set up class N` on their go-ahead. If they decline, leave
   the changes uncommitted and say so. If nothing was added, say there is nothing to
   commit.

Touch nothing else in the repository.
