## Summary

<!-- 1–3 sentences: what changed and why -->

## Change type

- [ ] Feature
- [ ] Bug fix
- [ ] Refactor / cleanup
- [ ] Infra / deploy / config
- [ ] Docs only
- [ ] **Shared contract** — API shape, interface, schema, or other seam used by more than one app/service

> Shared-contract changes should be reviewed by everyone who consumes the seam. Prefer landing the contract (and any fake/stub) before the real implementation when parallel work depends on it.

## Areas touched

<!-- Check all that apply; add notes if helpful -->

- [ ] Frontend / UI
- [ ] Backend / API
- [ ] Data / DB / migrations
- [ ] Integrations / sync / workers
- [ ] Auth / permissions / tenancy
- [ ] Infrastructure / CI / tooling
- [ ] Docs

## Test plan

<!-- What you ran, and how a reviewer can verify -->

- [ ] Automated checks relevant to this change pass (typecheck, lint, unit/integration tests, etc.)
- [ ] Manual verification steps below

**How to verify:**

1.
2.

**If applicable:**

- [ ] DB / migration changes apply cleanly
- [ ] API behavior and docs stay in sync
- [ ] Auth / permission boundaries still hold
- [ ] UI covers loading, empty, and error states for touched flows
- [ ] Works with mocks/stubs and/or real dependencies as intended

## Dependencies & coordination

- [ ] No shared contract or cross-team dependency
- [ ] Shared contract updated (link related PR if separate):
- [ ] Fakes / stubs / fixtures updated so other work is not blocked:
- [ ] Other teams/consumers notified:

## Risk & rollout

- [ ] No special rollout notes
- [ ] Feature flag, env var, migration order, or deploy sequencing called out below

**Notes:**

## Images (if applicable)

## Checklist

- [ ] Title and description are clear enough to review without digging through the branch
- [ ] No secrets, credentials, or sensitive customer data in the diff
- [ ] Right reviewers added for the areas touched
- [ ] Related ticket / task IDs (optional):
