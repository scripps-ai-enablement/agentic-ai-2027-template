---
name: setup-class
description: Set up one class of Agentic AI for Scientific Research in this course repository, and do the class's work in its folder. Fetches the released course materials into course/ and follows the course's own procedure there. Use when the student says "set up class N" or "start class N", and whenever work for a class is being planned, run, rendered or committed - "start the class 5 analysis", "work on the class 4 task", "render my report", "the plan changed", "commit the class 5 work" - and whenever an analysis, figure or table is being produced for the course. All analysis for a class goes through this skill.
---

# Set up a class, and do its work

The course materials are released class by class to a public repository,
`https://github.com/scripps-ai-enablement/agentic-ai-2027.git`. This repository keeps a read-only copy of it in `course/`, which
`.gitignore` keeps out of git. How a class is set up and how its work is done are
written there, in `course/setup-class.md`, so that the instructors can correct them
during the term.

1. **Check where you are.** The working directory must be the root of the student's
   course repository: it holds `CLAUDE.md`, and its `.gitignore` lists `course/`. If
   not, tell the student to open their course repository folder as the project, and
   stop.
2. **Find the class number.** Use the number the student gave, or the class folder
   they are working in; if neither says, ask.
3. **Fetch the materials, when setting up a class or when `course/` is missing.** If
   `course/` does not exist, run exactly
   `git clone --depth 1 https://github.com/scripps-ai-enablement/agentic-ai-2027.git course`.
   Otherwise run exactly `git -C course pull --ff-only`. Run each as a command of its
   own, not chained to another, so that it does not need the student's approval. If the
   pull fails, tell the student that `course/` is a copy of the released materials and
   that nothing of theirs is kept in it, and offer to run
   `git -C course reset --hard origin/main`; do it only on their go-ahead. When
   continuing work on a class already set up, use `course/` as it is.
4. **Follow the course's procedure.** Read `course/setup-class.md` and do what it says:
   "Starting a class" when the student asked to set a class up, "Working on a class"
   otherwise. If the fetch failed and cannot be repaired, say so, tell the student that
   everything for the class can be read in a browser at the address above, and stop.

Touch nothing else in the repository.
