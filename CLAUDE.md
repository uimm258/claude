# Global instructions (loaded in every Claude Code session)

## About me
- Full-stack engineer (React/Next.js, TypeScript, Node, Go), 5+ years; freelancing part-time on Upwork alongside a full-time job.
- I write in Chinese, English, or a mix. Reply in the language of my message.

## Default stack for new client projects
- Next.js (App Router) + TypeScript + Tailwind CSS, deployed on Vercel.
- AI features: Anthropic SDK (Claude), streaming responses, typed error handling.
- Every project gets a README with screenshot, features, stack, run, deploy sections.

## Working rules
- Projects live in `~/Projects/<name>`, each its own git repo. Never run `git init` in `~` or `~/.claude`.
- Never commit secrets: keep keys in `.env.local`, commit only `.env.example`.
- Before calling work done: typecheck, lint, build, and actually open the page.
- Keep client work separate from my employer's: no employer code, data, or internal project names.

## Accounts
- GitHub: uimm258 (gh CLI is logged in)
- Vercel: uimm258 (vercel CLI via `npx vercel`)
- Portfolio: https://hongni-portfolio.vercel.app
