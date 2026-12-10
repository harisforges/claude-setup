#!/usr/bin/env bash
# Installs Claude Code rules, skills and plugins for the current user.
# Safe to run again: each part replaces its own files, and a failed part is skipped.
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
C="$HOME/.claude"
TMP=$(mktemp -d)
mkdir -p "$C/skills"
log() { echo "[claude-setup] $*"; }

# Rules and own skills
cp "$HERE/CLAUDE.md" "$C/CLAUDE.md" && cp -r "$HERE/skills/." "$C/skills/" && log "rules and grill-me installed"

# antislop: UI, copy and code-comment rules
(cd "$TMP" && npm pack antislop-ai --silent >/dev/null && tar xzf antislop-ai-*.tgz) \
  && cp -r "$TMP"/package/skills/antislop* "$C/skills/" && log "antislop installed" || log "antislop skipped"

# Superpowers: plan, test-driven build, review
{ claude plugin marketplace add obra/superpowers-marketplace >/dev/null \
  && claude plugin install superpowers@superpowers-marketplace >/dev/null \
  && log "superpowers installed"; } || log "superpowers skipped"

# Marketing and sales skills (coreyhaines31/marketingskills)
MARKETING="product-marketing copywriting copy-editing cro seo-audit ai-seo ads ad-creative emails social video
  influencer-marketing content-strategy offers pricing launch lead-magnets cold-email prospecting sales-enablement
  customer-research competitors marketing-plan analytics referrals churn-prevention
  conversion-tracking attribution ab-testing schema popups marketing-psychology marketing-ideas
  competitor-profiling revops sms site-architecture"
if git clone -q --depth 1 https://github.com/coreyhaines31/marketingskills "$TMP/mk"; then
  for s in $MARKETING; do rm -rf "$C/skills/$s"; cp -r "$TMP/mk/skills/$s" "$C/skills/"; done
  rm -rf "$C/tools" && cp -r "$TMP/mk/tools" "$C/tools"
  log "marketing skills installed"
else log "marketing skills skipped"; fi

# Business and operations skills (anthropics/knowledge-work-plugins)
OPS="small-business/skills/proposal-builder small-business/skills/contract-review small-business/skills/invoice-chase
  small-business/skills/cash-flow-snapshot small-business/skills/inventory-planner small-business/skills/restock
  small-business/skills/review-reputation small-business/skills/business-pulse small-business/skills/month-end-prep
  small-business/skills/reactivate small-business/skills/ad-manager small-business/skills/report-builder
  small-business/skills/report-pack small-business/skills/lead-finder
  operations/skills/process-doc operations/skills/vendor-review operations/skills/status-report
  customer-support/skills/draft-response sales/skills/call-prep sales/skills/call-summary
  sales/skills/handle-objection data/skills/analyze data/skills/explore-data"
if git clone -q --depth 1 https://github.com/anthropics/knowledge-work-plugins "$TMP/kwp"; then
  for s in $OPS; do n=$(basename "$s"); rm -rf "$C/skills/$n"; cp -r "$TMP/kwp/$s" "$C/skills/"; done
  rm -rf "$C/shared" && cp -r "$TMP/kwp/small-business/shared" "$C/shared"
  log "business skills installed"
else log "business skills skipped"; fi

# Browser testing for web apps (anthropics/skills)
if git clone -q --depth 1 https://github.com/anthropics/skills "$TMP/as"; then
  rm -rf "$C/skills/webapp-testing" && cp -r "$TMP/as/skills/webapp-testing" "$C/skills/"
  log "webapp-testing installed"
else log "webapp-testing skipped"; fi

rm -rf "$TMP"
