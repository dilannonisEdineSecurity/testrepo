# UAT Real Data Cleanup Checklist

Use this checklist before User Acceptance Testing (UAT) to remove sandbox/test noise and keep only valid master data + meaningful transactions.

## 1) Freeze and Protect

- [ ] Confirm UAT date/time and freeze non-critical changes.
- [ ] Stop all demo/seed scripts and any auto-seeding jobs.
- [ ] Take full DB backup and verify rollback plan.
- [ ] Backup object/file storage and export critical config tables.

## 2) Classify Data (Keep / Archive / Purge)

### Keep (Master Data)

- [ ] Vendors, outlets, service areas, departments, categories.
- [ ] Products/items, variants, pricing rules, tax rules.
- [ ] Delivery zones, slot configurations, operating hours.
- [ ] User roles, permissions, approval workflows.
- [ ] Core app settings required for production-like behavior.

### Archive then Purge (if needed)

- [ ] Old transactions needed only for audit/reference.
- [ ] Historic logs/reports not required for UAT execution.

### Purge (Temporary / Test Data)

- [ ] Demo/test users and fake identities.
- [ ] Test carts, test orders, failed mock payments, seed tickets.
- [ ] Dummy notifications, test OTP/email/SMS logs.
- [ ] QA-only comments, fake addresses, mock wallet movements.

## 3) Remove Sandbox / Non-Prod Settings

- [ ] Remove sandbox API keys and test credentials.
- [ ] Remove mock webhook URLs and callback endpoints.
- [ ] Remove non-prod payment gateway configs.
- [ ] Clean CORS/allowlists pointing to dev/stage/test domains.
- [ ] Turn off QA-only/debug feature flags and toggles.

## 4) Execute Safe Cleanup

- [ ] Delete data using explicit filters (known test patterns, seed IDs).
- [ ] Archive first when deletion confidence is low.
- [ ] Follow dependency order to avoid orphan records.
- [ ] Re-run orphan checks after cleanup.

## 5) Integrity Validation

- [ ] Verify all mandatory master records still exist.
- [ ] Validate foreign key consistency and relation integrity.
- [ ] Rebuild/recompute derived or summary tables.
- [ ] Clear and warm caches (Redis/search/indexes if used).

## 6) End-to-End UAT Readiness Checks

- [ ] Login/registration with real-like accounts.
- [ ] Browse/search/product detail flows.
- [ ] Cart/checkout/payment callback flow.
- [ ] Order tracking and status transitions.
- [ ] Admin and vendor workflows with real data.
- [ ] Confirm no UI/API response contains "sandbox", "demo", or "test".

## 7) Operational Guardrails

- [ ] Disable jobs that regenerate temporary data.
- [ ] Rotate old test secrets/tokens.
- [ ] Add alerts for suspicious test-pattern inserts post-cleanup.
- [ ] Document final sign-off and rollback trigger conditions.

## Common Misses

- Leaving sandbox webhooks in settings.
- Cleaning DB but forgetting cache/search indexes.
- Test users still linked to real vendor/outlet records.
- Nightly jobs silently recreating demo data.

## Suggested Timeline

- Day 1: Classify data + backups + script review.
- Day 2: Dry run in staging copy.
- Day 3: Production cleanup window + validation + sign-off.

