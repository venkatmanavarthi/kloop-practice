# KrackLoop Labs

Hands-on labs for [KrackLoop](https://github.com/venkatmanavarthi/kloop). Each step breaks something
in a real container. The learner investigates in a terminal, fixes it, and clicks **Check**. The next
step unlocks once the check passes.

The app doesn't ship any labs. It downloads `dist/` from this repo, checks each bundle's sha256,
validates it, and keeps a copy so labs work offline. Pushing to `main` publishes.

## A lab

```
labs/<id>/lab.json         id, version, track, title, image, steps and hints
labs/<id>/files/…          copied into the container's workdir (files starting with #! are executable)
labs/<id>/boot.sh          starts the lab's services (dockerd, k3s) every time the container starts
labs/<id>/setup.sh         runs once in a fresh container, after the files are copied
labs/<id>/steps/<step>/
  README.md                what's wrong and the task, shown beside the terminal
  break.sh                 puts the environment into the broken state
  check.sh                 exits 0 once it's fixed; otherwise says what's still wrong
  solution.sh              one way to fix it
```

Rules that keep labs working:

- **Steps build on each other.** Step N starts from the state after every earlier step's break and
  solution. A `break.sh` runs on the learner's own fixed code, so it should overwrite whole files
  rather than edit lines the learner may have changed.
- **Check behaviour, not text.** Run the program or the tests. Where a learner could cheat, such as
  by editing a test, run the check's own assertions instead.
- **No linting or answers in the files.** The learner finds the problem from the error.
- **Scripts run inside the container only**, as `bash -c` arguments with `LAB_DIR` set. They're
  never written into the container, so the check and the solution stay hidden.
- **Name the shell.** `shell` defaults to `bash`. Alpine and k3s images only have `sh`, so say so
  in `lab.json` and write POSIX scripts.
- **Services go in `boot.sh`.** Quitting the app stops the container, and a background daemon
  started in `setup.sh` is gone after that. `boot.sh` runs on every start, so make it idempotent.
- **Change something, bump `version`.** Learners on an older version start the lab over.

## Writing and testing labs

With this repo checked out next to the app:

```bash
cd ../kloop && bun run labs:verify            # every step: broken fails the check, solved passes it
cd ../kloop && KRACKLOOP_LABS_DIR=../kloop-practice/labs bun run dev   # try them in the app
bun build.ts                                  # rebuild dist/ before committing
```
