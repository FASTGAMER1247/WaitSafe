# prompts/

Reusable task prompts for coding agents, numbered in build order. Paste one into your agent (Antigravity/Gemini, Claude Code, Cursor, etc.) as the task.

Every prompt assumes the agent has read: `AGENTS.md`, `context.yaml`, `PROJECT_STATUS.md`, `KNOWLEDGE_BASE.md`. `00_session_start.md` makes that explicit; use it to open a session, then paste the task prompt.

| File | When |
|---|---|
| 00_session_start.md | Start of every session |
| 01_scaffold_and_hello_world.md | 18-20 Dec: project, local run, Cloud deploy, future-call test |
| 02_data_models.md | Models and migrations |
| 03_auth_and_contacts.md | Sign-in, trusted contacts |
| 04_journey_state_machine.md | F1 journey and server-side state machine |
| 05_checkin_future_calls.md | F2 deadlines, grace, ETA overdue |
| 06_alert_delivery.md | Email alerts, idempotent sending |
| 07_emergency_and_location.md | F3 emergency share, location pings |
| 08_flutter_screens.md | The 8 screens |
| 09_contact_status_streaming.md | F4 contact status view |
| 10_demo_mode.md | F5 compressed timings |
| 11_review_and_hardening.md | Review pass, tests, honesty copy |
| 12_deploy_and_submit.md | Final deploy, README, submission |
| 99_session_end.md | End of every session |

Rules for editing prompts: keep them task-sized, name the files they touch, and state acceptance criteria. Replace `<...>` placeholders before use.
