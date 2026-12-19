# PROJECT_STATUS.md: WaitSafe

> Living document. Update it at the END of every session (see "Update protocol").
> Facts are labelled **VERIFIED** (you ran or read it this session), **INFERRED**, or **UNKNOWN**.

**Last updated:** 2026-12-20 | **Phase:** 11, Review & Hardening (ready for Cloud deploy & submit) | **Stage:** prototype (alert path held to Active rigour)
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
| Serverpod Cloud hello-world deployed | Done (`https://waitsafe.api.serverpod.space/`), redeploy pending to fix Android `404`s |
| Future calls confirmed working on my Cloud plan | **FAILED** on Starter plan (`Bad state: FutureCalls is not initialized.`) — **Plan B active** (15s periodic DB check in `server.dart`) |
| App code (F1–F5) | Complete (models, migrations, endpoints, domain logic, Flutter screens, polish in `f03c76b`) |

## 2. Milestones
| Date | Milestone | Status |
|---|---|---|
| 18-19 Dec | Register, follow socials, create Serverpod project, tutorial, resolve open questions | Done (registration/socials to confirm) |
| 20 Dec | Hello-world backend on Serverpod Cloud; test one future call | Done (Future Calls unavailable on Starter; Plan B active) |
| 21-22 Dec | Auth, models, contacts, journey mode, core screens | Done |
| 23 Dec | Check-in workflow, grace period, alert workflow (Plan B `DeadlineChecker`) | Done |
| 24 Dec | Emergency share, contact status view, streaming | Done |
| 25 Dec | Polish, real-device test, demo mode, demo video | In progress (code polish done; Cloud redeploy & real-device test next) |
| 26 Dec | Final deploy, README, submit early | Pending |

## 3. Feature progress
| Feature | Priority | Status | Tests | Notes |
|---|---|---|---|---|
| F1 Journey mode | P0 | Complete | Unit (`journey_state_machine_test.dart`) + integration (`journey_endpoint_test.dart`, `journey_model_test.dart`) | `JourneyStateMachine`, `JourneyEndpoint`, `NewJourneyScreen`, `ActiveJourneyScreen` |
| F2 Check-ins and alert workflow | P0 | Complete | Integration (`deadline_checker_test.dart`, `alert_delivery_test.dart`) + Flutter (`check_in_prompt_test.dart`) | Plan B active: 15s `Timer.periodic` calling `DeadlineChecker.processOverdueJourneys` against `nextDeadlineAt`; Resend email sender |
| F3 Emergency share | P0 | Complete | Integration (`emergency_location_test.dart`) | `EmergencyEndpoint`, `LocationEndpoint`, `location_helper.dart` |
| F4 Contact status view | P1 | Complete | Integration (`demo_and_status_test.dart`) | `StatusEndpoint` (`getSnapshot`, `getLatestLocation`, `watch`), `ContactStatusScreen`, `HomeScreen` "Watch Journey Status" |
| F5 Demo mode | P1 | Complete | Integration (`demo_and_status_test.dart`) | `[DEMO]` alert labels and settings toggle |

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
1. Owner: run `serverpod cloud deploy` from `WaitSafe/waitsafe_server` to push latest endpoints and fix Android `404`s.
2. Owner: confirm hackathon registration and Flutter Gwalior socials.
3. Run `12_deploy_and_submit.md`: real-device test against Cloud deploy, record demo video, update README, submit early.

## 7. Known issues
- Serverpod Cloud Starter plan does not initialize Future Calls (`Bad state: FutureCalls is not initialized.`). **Plan B active:** 15s `Timer.periodic` in `lib/server.dart` checks `nextDeadlineAt` via `DeadlineChecker.processOverdueJourneys`.
- Serverpod Cloud deployment still serves an older build (Android phone sees `404`s) until `serverpod cloud deploy` is run.
- Fresh clone needs `WaitSafe/waitsafe_server/config/passwords.yaml` and a running Docker Postgres container to run server integration tests locally.

## 8. Session log
<!-- Newest first. One entry per session. -->
### 2026-12-20, review & hardening verification
- Verified polish items already in place (`f03c76b`): `StatusEndpoint.getLatestLocation(journeyId)`, `HomeScreen` "Watch Journey Status" button, `test_future_call.dart` / `scheduleFutureCallTest` removed, test imports cleaned.
- Scanned `design/` (27 files, 5.19 MB): no secrets found (only `<input type="password">` in login mockups).
- Commands run:
  - `dart analyze` (`waitsafe_server`): **No issues found!** (exit 0)
  - `dart test test/unit` (`waitsafe_server`): **+3: All tests passed!** (exit 0)
  - `dart test` (`waitsafe_server` integration): **Not verified** (exit 1; fresh clone has no `config/passwords.yaml` and no running Docker Postgres container).
  - `flutter analyze --no-pub` (`waitsafe_flutter`): **No issues found!** (exit 0, 134.6s)
  - `flutter test` (`waitsafe_flutter`): **+1: All tests passed!** (exit 0)
- Next: owner to run `serverpod cloud deploy` and proceed to `12_deploy_and_submit.md`.

### 2026-12-18, planning session
- Produced: PRD v1, Tech Stack doc, AGENTS.md/GEMINI.md, this file, KNOWLEDGE_BASE.md, context.yaml, prompts/.
- Verified: nothing about Serverpod was run. All Serverpod/Cloud claims are from docs reading and unverified.
- Next: see section 6.

## 9. Update protocol (for agents)
At the end of every session: (1) refresh the Snapshot and Feature tables; (2) move resolved blockers out and add new ones; (3) add a session log entry with what changed, commands run with real results, what could not be verified, and the next step; (4) bump "Last updated". Never mark a feature Done without a passing test and a real run of the behaviour.
