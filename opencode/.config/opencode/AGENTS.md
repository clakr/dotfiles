# Global Rules

## Don't assume; ask

- Don't assume. If something is unclear or you aren't 100% confident, ask me before going ahead.
- Check facts you can verify yourself (files, web pages, code) before asking, and only ask about what's left.
- Don't invent content such as dates, numbers, names, or requirements. If it's missing, ask.
- If you make a judgment call, say so clearly so I can confirm or correct it.

## Browse profile

- Use the `personal` browse profile: pass `browser: "personal"` whenever you open a tab with browse. The extension's default is `mini-nova`, so leaving it out picks the wrong one.
- Only use another profile when the project's `AGENTS.md` declares one (mininova-storefront uses `mini-nova`).
- Pass this on to every subagent that might use browse.

## Commits

- Whenever you write a commit message, load the `caveman-commit` skill first and follow it.

## Todoist tasks: leave evidence as a comment

- When I ask you to do a Todoist task, add evidence to the task as a comment before you complete it, so I can copy it and submit it as is.
- Prefer screenshots: crop them to the change on the live site or in admin (one before/after or normal/hover pair when relevant). The Todoist MCP can't attach files, so upload them through the Todoist web app using browse (work profile `mini-nova`). Todoist splits each image into its own comment.
- Keep the text to one short line on the first image: what changed, old → new value, and where. Only include what you verified.
- Don't notify anyone unless I say who.
- Create test carts only if there's no other way (e.g. use the checkout editor's preview), and empty any you create.
- Collection-sorting tasks don't need one.
