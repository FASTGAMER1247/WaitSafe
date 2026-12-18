# PROJECT_STATUS.md: WaitSafe

> Living document. Update it at the END of every session (see "Update protocol").
> Facts are labelled **VERIFIED** (you ran or read it this session), **INFERRED**, or **UNKNOWN**.

**Last updated:** 2026-12-18 | **Phase:** 0, Planning | **Stage:** prototype (alert path held to Active rigour)
**Deadline:** submit by 2026-12-26 (window opens 2026-12-20). Aim to submit on the 25th or early on the 26th.

## 1. Snapshot
| Item | Status |
|---|---|
| Idea chosen (WaitSafe) | Done |
| PRD v1 | Done (draft, open questions remain) |
| Tech stack doc | Done |
| AGENTS.md / GEMINI.md | Done |
| Hackathon registration | UNKNOWN, owner to confirm |
| Followed Flutter Gwalior on all socials | UNKNOWN, owner to confirm (mandatory) |
| Serverpod project created | Done (`serverpod_cli 4.2.0`) |
| Serverpod Cloud hello-world deployed | Done (`https://waitsafe.api.serverpod.space/`) |
| Future calls confirmed working on my Cloud plan | **FAILED** on Starter plan (`Bad state: FutureCalls is not initialized.`) |
| Any app code | None |

## 2. Milestones
| Date | Milestone | Status |
|---|---|---|
| 18-19 Dec | Register, follow socials, create Serverpod project, tutorial, resolve open questions | In progress |
| 20 Dec | Hello-world backend on Serverpod Cloud; test one future call | Not started |
| 21-22 Dec | Auth, models, contacts, journey mode, core screens | Not started |
| 23 Dec | Check-in future calls, grace period, alert workflow (the heart) | Not started |
| 24 Dec | Emergency share, contact status view, streaming | Not started |
| 25 Dec | Polish, real-device test, demo mode, demo video | Not started |
| 26 Dec | Final deploy, README, submit early | Not started |

## 3. Feature progress
| Feature | Priority | Status | Tests | Notes |
|---|---|---|---|---|
| F1 Journey mode | P0 | Not started | none | |
| F2 Check-ins and alert workflow | P0 | Not started | none | Depends on future-call verification |
| F3 Emergency share | P0 | Not started | none | |
| F4 Contact status view | P1 | Not started | none | Cut first if late |
| F5 Demo mode | P1 | Not started | none | Needed for a good demo video |

## 4. Blockers and open questions
1. **Future calls on Serverpod Cloud** (`[DOCS]`, unverified on deploy): Starter ($5/mo) uses scale-to-zero and disables Future Calls; Growth ($20/mo + usage) and Enterprise ($799/mo + usage) support them. Plan: request hackathon credits from Flutter Gwalior or upgrade to Growth for the week. The periodic in-server fallback is **likely invalid on Starter** because scale-to-zero pauses the timer when idle. Still test a trivial future call on the hello-world deploy on Dec 20.
2. Contacts: email alert plus optional app view is an ASSUMPTION. Confirm.
3. **Email provider** (`[DOCS]`): None of the major providers allow sending to arbitrary external addresses via API without a verified domain. Shortlist:
   - **Resend:** 3,000/mo (100/day), up to 3 verified domains. Without a domain, `onboarding@resend.dev` sends only to your own account email (works for a demo if your own inbox plays the trusted contact).
   - **Brevo:** 300/day free forever (adds branding; needs sender/domain verification for reliable external sending).
   - **SendGrid:** no permanent free tier (60-day trial only).
   - *Decision pending:* pick Resend (own-inbox demo) or Brevo.
4. State management choice (Riverpod or Provider): pick what the owner already knows.
5. Android only, or iOS too? Assumed Android only.
6. Serverpod version to pin (3.x vs 4.x docs differ).

## 5. Decisions log
See `context.yaml` > `decisions`. Add new decisions to BOTH places (one line here, full entry there).
- 2026-12-18: D-001 to D-006 recorded.

## 6. Next actions (in order)
1. Owner: confirm registration and socials.
2. Create the Serverpod project; record the exact Serverpod version.
3. Run locally (`serverpod start`, Docker Postgres); record real commands in `context.yaml` > `commands`.
4. Deploy hello-world with `scloud`; record what actually happened.
5. Add a trivial future call; confirm it fires on the deployed instance. Record the result under Blockers.
6. Start F1 with `prompts/02_data_models.md`.

## 7. Known issues
None yet (no code).

## 8. Session log
<!-- Newest first. One entry per session. -->
### 2026-12-18, planning session
- Produced: PRD v1, Tech Stack doc, AGENTS.md/GEMINI.md, this file, KNOWLEDGE_BASE.md, context.yaml, prompts/.
- Verified: nothing about Serverpod was run. All Serverpod/Cloud claims are from docs reading and unverified.
- Next: see section 6.

## 9. Update protocol (for agents)
At the end of every session: (1) refresh the Snapshot and Feature tables; (2) move resolved blockers out and add new ones; (3) add a session log entry with what changed, commands run with real results, what could not be verified, and the next step; (4) bump "Last updated". Never mark a feature Done without a passing test and a real run of the behaviour.
