# Task: review and hardening pass

Act as a reviewer, not an implementer. Report findings first, ordered by severity, each with evidence (file and line) and a suggested fix; separate must-fix from nice-to-have. Do not change code until I pick items.

Check:
1. Authorisation on every endpoint (user can only touch own data; contacts only their journeys).
2. State machine: no path to alert without a missed deadline, ETA overdue, or manual trigger; terminal states immutable.
3. Idempotency: duplicate or stale future-call fires, repeated emergency presses.
4. Secrets: none in code, logs, tests, commits or screenshots; `passwords.yaml` ignored by git.
5. Privacy: location only to chosen contacts; retention cleanup works.
6. Honesty: UI and email copy never promise safety.
7. Error, empty, loading states; timeouts on external calls.
8. Tests: real assertions, none weakened or skipped.
9. Compliance checklist in KNOWLEDGE_BASE section 9.

Run format, analyze, tests and report real results.
