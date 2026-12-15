---
name: client-project
description: Start, build, and ship a freelance client project end to end (scaffold, build, verify, push to GitHub, deploy to Vercel, hand off). Use when I say I won a job, start a new client project, or need to ship or hand off one.
---

# Client project: start → ship → hand off

## Start
1. Ask for (or read from the pasted job/chat): client name, project name, scope, deadline, whether the repo should be private, whether the client owns the GitHub/Vercel accounts.
2. Scaffold in `~/Projects/<project-name>`:
   `npx create-next-app@latest <name> --ts --tailwind --eslint --app --src-dir --import-alias "@/*" --use-npm --yes`
   Read `node_modules/next/dist/docs/` for anything version-specific before writing code.
3. Write `SCOPE.md` in the repo: agreed features as a checklist, out-of-scope list, deadline, milestones. This is the reference when the client asks for "one more thing".

## Build
- Small commits with clear messages. Keep secrets in `.env.local`; add every new var to `.env.example`.
- After each feature: `npx tsc --noEmit && npm run lint && npm run build`, then open the page (headless Chrome screenshot is fine) and look at it.

## Ship
1. GitHub: `gh repo create uimm258/<name> --private --source . --push` (private by default for client work).
2. Vercel: `npx vercel deploy --prod --yes`; set env vars with `npx vercel env add`.
3. Check the production URL loads (curl for 200 + title), and the main flow works.

## Hand off
- Update README: what it does, how to run, env vars, how to deploy.
- Write a short handoff message for the client: live URL, repo, what was delivered against SCOPE.md, known limits, how to request changes.
- If the client should own the code: transfer the repo (`gh repo transfer`) and have them import it on their own Vercel.
- Ask for a review on Upwork once they've confirmed.
