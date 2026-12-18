# Task: F5 demo mode (P1)

- A settings toggle that makes new journeys use compressed timings: check-in about 20s, grace about 10s.
- The server applies the timings (stored on the Journey as `checkInIntervalSec` and `graceSec`); the client must not simulate them.
- Demo journeys are visibly labelled in the UI and in alert emails ("DEMO") so no one mistakes them for real alerts.
- Production defaults remain unchanged and tested.

Tests: demo journey stores compressed values; normal journey unchanged; label present in the email body.
Acceptance: full missed-check-in to alert flow completes in under 60 seconds on the deployed backend. Record a timing and note it in PROJECT_STATUS.md.
