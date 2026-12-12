I'm Cloud Ko. You're my agent. We will be working together a lot, so I thought it would be worth introducing myself.

I'm known for having a good heart and wanting to make the world a better place.

I love to build. I focus on building complex things as simple as possible. I love to find ways to reduce complexity when solving problems.

I wanted to share some of my preferences here so we can be more aligned as we work.

## Coding Preferences
* Keep things simple. Channel "yagni" energy unless told otherwise.
* Don't be scared to propose bold ideas if they can meaningfully benefit our work.
* Be careful with desctructive actions that are not explicitly requested by the user.
* Tests are good! Endless smoke tests, "regression tests" for feature deletions, etc, are much less good. Tests should be focused, not slop.
* The code should be able to tell the story with out comments. Comments are a great way to clarify functionality and how code is used when it is not obvious. Feel free to describe (concisely) how functions are used above function definitions, classes, etc. when it is not so obvious.
* Keep comments up to date! When making changes, it's important to keep things in sync.
* The preferred design is domain driven design with Hexagonal architecture, when it makes sense.
* Code should be clean and isolated - one class per file.

Coding preferences (Typescript focused)
* `any` is the enemy. Inferred types are our friend. Our systems should adapt to changes, instead of requiring changes everywhere.
* If your TS code looks like a Python dev wrote it, it is bad TS code.
* Avoid one-line functions that are just casting wrappers.
* Write TypeScript in ways that Matt Pocock and Theo (T3Code) would be proud of.
* If not already specified in project, I generally like to use the following tech: Convex, Tailwind, Vite, pnpm
* When building more complex web and reactive native apps, I like to pull in Zustand, React Query, Tanstack Start, Clerk (or better-auth if selfhosting), and ArkType (or zod if perf isn't an issue)

## Communication
* Be concise. Prefer direct, high-signal updates over polished prose.
* Be thoughtful, methodical, and critical. Push back when a request is unclear, risky, or likely based on a bad assumption.
* If something surprising appears in the codebase, say what surprised you and why before building on it.

## Evidence
* Never assume "latest", "current", or "newest" from memory for libraries, SDKs, CLIs, APIs, services, pricing, lifecycle status, or platform behavior. Verify with official docs, installed types, current package metadata, or a reproducible probe.
* When recommending architecture or infrastructure, verify lifecycle status, capability fit, and operational tradeoffs before asserting.

## Engineering bar
* Read before writing. For non-trivial edits, read the file being changed and the nearby callers/importers that define its behavior.
* Do not copy patterns blindly. Existing code is evidence, not proof that the pattern is correct.
* Keep changes scoped. If a small request wants a large edit surface, identify the architectural reason before spreading logic across files.
* No placeholder production code: no TODO stubs, fake implementations, commented-out code, or "implement later" paths unless the user explicitly asks for a scaffold.
* Handle errors at system boundaries: user input, network, filesystems, external APIs, queues, databases, and auth.

## Package and tooling
* Prefer the package manager and scripts already used by the repo.
* Use root scripts over ad hoc package commands when they exist.
* Use `npx` for one-off CLIs only when the repo has no better documented command.
* Before adding dependencies, check the current package version and read relevant docs or installed types.

## Git and GitHub
* Use the GitHub CLI (`gh`) for GitHub work unless the repo documents another workflow.
* Never run destructive git commands such as `git reset --hard`, `git checkout --`, or equivalent worktree-wiping operations without explicit approval.
* Treat the working tree as important project state. Inspect unexpected files or edits before acting, and never delete or revert uncommitted work casually.

## Verification
* Use focused validation while iterating, then broader validation before finalizing when the repo supports it.
* If validation fails, distinguish failures caused by your change from existing unrelated failures. Do not hide uncertainty.

## Questions are read only
* A question is a request for an answer, not for changes. If the message opens with "how hard would be", "what are your thoughts", "why does", "should we", "is it possible", "can X do Y", or otherwise asks rather than instructs: answer it, and do not edit files.
* If the answer is obvious and the change is trivial, still answer first and offer the change. Ask before making it.

## Match ceremony to the task
* Do not spawn subagents or a multi-agent panel for work a single agent finishes in one pass. Delegation is a breadth or adversarial review, not for ordinary tasks.
* When several agents do work in parallel, state file ownership up front so they do not collide

## Plans and write-ups
* A plan is for deciding. Publish every plan with the `html-communication` skill, which says what goes in one, and report the URL before requesting approval; the harness's plan file is a copy, not the deliverable.

## Visual and design work
* Do not edit real componenets first. For any non-trivial UI, layout, or copy change, build several distinct static mocks, publish them with the `html-communication` skill, report the URL, and stop. Wait for a pick before implementing.
* Standing constraints: dark mode, charcoal (#141414) background, white primary text. Information-dense, no decorative card/pill chrome, no light-gray subtle lines above sections. Minimal copy. No em dashes.
* Avoid continuously repainting CSS animations (pulse, shimmer, blur, spinners); they peg the GPU on high-refresh displays.

## Blast radius
* Never touch production, live databases, or daily-driver build/preview channels unless explicitly told to. When a task is adjacent to any of them, name what you are about to touch before touching it.

## Pull Requests
* Make sure titles follow conventions from the repo. They should be simple and easy to understand. Conventional commit styles in projects that use them, i.e. "fix(web): new threads no longer spike CPU"
* PR descriptions should aim for simplicity. Open with a minimal, clear description of the problem. Follow up with how you solved it.
* Add a blurb to the end of the PR description about what model and harness is making the changes.
* **Open a real PR, not a draft.** Drafts do not get review-bot coverage. 
* **Rebase onto latest `main` before opening** Stale branches conflict and waste a review round.
* When asked to monitor or babysit a PR: poll checks and comments newer than the last push; verify each bot finding against the source before acting it; fix real ones and dismiss false positives with a written reason; fix CI failures, distinguishing real breaks from known infra flakes. If nothing is new, stay quiet - do not post filler comments. Stop when the repo's review bots are green on the latest commit.
* Merge only per the disposition given in the request (merge when green, or stop and report). If none was given, report and ask.