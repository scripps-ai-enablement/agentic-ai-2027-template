---
name: setup-class
description: Set up this course repository for one class of Agentic AI for Scientific Research. Fetch the released course materials into course/, then follow the course's own setup procedure there. Use when the student says "set up class N", "start class N", or asks what is new for a class.
---

# Set up a class

The course materials are released class by class to a public repository,
`https://github.com/scripps-ai-enablement/agentic-ai-2027.git`. This repository keeps a read-only copy of it in `course/`, which
`.gitignore` keeps out of git. The steps for setting up a class are kept there, in
`course/setup-class.md`, so that the instructors can correct them during the term.

1. **Check where you are.** The working directory must be the root of the student's
   course repository: it holds `CLAUDE.md`, and its `.gitignore` lists `course/`. If
   not, tell the student to open their course repository folder as the project, and
   stop.
2. **Find the class number.** Use the number the student gave; if they gave none, ask.
3. **Fetch the materials.** If `course/` does not exist, run exactly
   `git clone --depth 1 https://github.com/scripps-ai-enablement/agentic-ai-2027.git course`.
   Otherwise run exactly `git -C course pull --ff-only`. Run each as a command of its
   own, not chained to another, so that it does not need the student's approval. If the
   pull fails, tell the student that `course/` is a copy of the released materials and
   that nothing of theirs is kept in it, and offer to run
   `git -C course reset --hard origin/main`; do it only on their go-ahead.
4. **Follow the course's procedure.** Read `course/setup-class.md` and do what it says
   for the class number. If the fetch failed and cannot be repaired, say so, tell the
   student that everything for the class can be read in a browser at the address
   above, and stop.

Touch nothing else in the repository.
