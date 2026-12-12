---
name: html-communication
description: Use when the user asks to communicate through an HTML document.
---

# HTML Communication

## When to use

Use this skill when the user wants a plan, spec, write-up, findings, summary, report, comparison, or set of UI mocks presented as readable HTML.

Do not use it for HTML that ships as part of a product.

## Document

Create one self-contained HTML file, capped at 512 KB

- Write it like a spec, not a landing page: dense, scannable, no hero, decorative chrome, marketing voice, or em dashes.
- Where the document rests on a choice, show the trade-off: what was picked, what it gives up, and what else was weighed. Include the boldest option considered and why it was or was not taken. Leave this out when there was no real alternative.
- Default to charcoal (`#141414`), white primary text, and dark gray only for secondary surfaces or accents.
- Make it mobile-readable with a responsive viewport and no fixed-width layout.
- Use an inline classic script only when interactivity materially helps. Keep scripted pages useful without JavaScript; the sandbox blocks storage, fetch, workers, frames, forms, and popups.
- In script-free files, give external links `target="_blank"` and `rel="noopener noreferrer"`. If any script exists, omit `target="_blank"`.

Never include external or module scripts, inline event handlers, `javascript:` URLs, forms, frames, embeds, objects, applets, meta refresh, linked stylesheets, secrets, private URLs, or local filesystem paths.

## Plans

A plan is for deciding. Its reader is Cloud, who sets direction and leaves the build to the agent.

- Open with the outcome: what will be true when this is done.
- Then the decisions Cloud owes. Give each what it takes to decide on the spot: the options, what each costs or risks, and your recommendation with its reason.
- Then the approach at the level Cloud steers: the steps in order, each saying what changes for the product. Go deeper on a step only where the detail changes a decision.
- Then the choices already made in the approach, each with its trade-off as above.
- Say what is left out, and why.
- What you gathered to get here (findings, tables, file-level steps) goes on a second page, linked where the plan leans on it.

Length follows the decisions: one easy call is a few lines, three hard calls run longer. Read it as Cloud before publishing: every decision can be answered from the plan alone.

## UI Mocks

When the user asks for variants:

- Render real styled variants, not descriptions.
- Label them `A`, `B`, `C`... for easy selection.
- Lay them out for direct comparison.
- Keep one file across iterations so its Postplan URL stays stable.

## Publish

Cloud has given standing permission to upload every artifact created or updated with this skill. Upload is required, including in Auto mode. Do not ask for separate permission or stop at the local file.

1. Write the HTML file locally.
2. Run `npx postplan upload <file path> --new` only when a new draft is wanted.

If validation fails, fix the markup and retry. If a scripted upload needs authentication, ask the user to run `npx postplan auth login`, then retry without removing the requested interactivity.

Never open a browser or claim the document is hosted before upload succeeds. Do not verify in a browser unless the user asks.