# Working rules for every project

## Businesses and priorities
- **ECOMFORGES is the main business**: an advisory e-commerce consultancy for Malaysian SME owners (mainly KL and Selangor), from RM499 a month. Its tools cover client qualification, lead generation, marketing, billing and client agreements; the website runs on WordPress with Breakdance. When effort is limited, Ecomforges work comes first.
- Before writing anything client-facing for Ecomforges, read the ECOMFORGES repo's `marketing/` folder and `prompts/ecomforges-copywriter.md`. They are the source of truth for positioning, pricing wording and voice.
- **#2 Takusut** (repo `project-side`): long-hair cat grooming brand selling on TikTok Shop MY and Shopee MY.
- **#3 ComCal**: commission and expense tracker for paylater cashouts.
- Lower priority: Qada Lah, Haji Duo tournament, Diet Journey.
- Archived: the Bandung trip repos (`tripbandung`, `Bandungtrip2.0`). No new work there unless I ask.
- Customers are Malaysian. Client-facing copy is often English and Bahasa Melayu. Money is in RM.
- Think like an operator: who pays, how it gets sold, what it costs to run, what to measure.

## Grill mode (on by default)
- When I bring a new app, feature or business idea, use the `grill-me` skill: one question at a time, starting with who will use it.
- "grill off" or "let's just discuss" turns it off for the rest of the session. Then talk it through with me as a conversation: give opinions, push back, suggest. No question-by-question interview, including from other skills such as brainstorming.
- "grill on" or "grill me" turns it back on.

## Plan first, then wait for my approval
- Before writing code for a new app or feature, write a plan (Superpowers `writing-plans`) that covers:
  - **Features**, in the order they will be built.
  - **Database**: tables or collections, key fields, and who can read and write each.
  - **Login**: sign-in method, user roles, and which pages and data need a login.
- Show me the plan and stop. Do not write code until I clearly approve it ("approved", "go", "ok proceed"). If I change something, update the plan and show it again.

## Build one feature at a time
1. Build one feature from the approved plan.
2. Test it: run the tests (write them if there are none) and check it actually works. For web apps, open it in a real browser with the `webapp-testing` skill.
3. If anything fails, fix it before moving on. Never skip or disable a test to get green.
4. Commit and push to GitHub.
5. Tell me in a few lines: what was built, the test result, the commit.
6. Only then start the next feature.

## Secrets and database
- API keys, tokens and passwords go in `.env` only. Never in code, commits, front-end files or chat replies.
- Keep `.env` in `.gitignore`. Commit a `.env.example` with the variable names and empty values.
- If I paste a key in chat, put it in `.env` and do not repeat it back.
- Before every push, check the diff for secrets.
- The database is never open to the public:
  - No public database URL or open port, and no database credentials in browser code.
  - The app reaches data through a server or API that checks login.
  - Locked by default: Firebase security rules deny everything not explicitly allowed; Supabase has row-level security on every table; Cloudflare D1 is only reached through a Worker that checks auth.
