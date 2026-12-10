# claude-setup

Rules, skills and plugins that Claude Code installs at the start of every session.

| File | What it is |
|---|---|
| `CLAUDE.md` | Working rules: business priorities, grill mode, plan approval, one feature at a time, secrets and database |
| `skills/grill-me/` | Asks one question at a time about a new idea. Say "grill off" to just discuss, "grill on" to resume |
| `skills/malay-copy/` | Natural Malaysian BM copy, by channel |
| `skills/marketplace-seller/` | Shopee MY and TikTok Shop MY: margin, listings, campaigns, affiliates, shop health |
| `install.sh` | Copies the above into `~/.claude/` and installs the skills below |

`install.sh` also installs:

- **antislop** (npm `antislop-ai`): UI, copy and code-comment rules
- **Superpowers** (plugin from `obra/superpowers-marketplace`): brainstorm, plan, test-driven build, review
- **Marketing and sales skills** from `coreyhaines31/marketingskills`
- **Business, sales, operations and data skills** from `anthropics/knowledge-work-plugins`
- **webapp-testing** from `anthropics/skills`: checks web apps in a real browser

Each part is skipped if it fails, so a session always starts.

## Use it

Cloud environments run this in their setup script:

```bash
git clone -q --depth 1 https://github.com/harisforges/claude-setup /tmp/claude-setup \
  && bash /tmp/claude-setup/install.sh \
  || echo "claude-setup skipped"
```

On your own computer (macOS or Linux), clone the repo and run `bash install.sh` once. Run it again to update.

To change a rule or the skill list, edit this repo. New sessions pick it up.
