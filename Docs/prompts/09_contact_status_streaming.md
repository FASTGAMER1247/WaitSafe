# Task: F4 contact status view with streaming (P1)

Only start if F1-F3 are Done in PROJECT_STATUS.md.

- `status.watch` streams journey status (Active, Late, Alerted, Arrived) and last known location to an authorised contact in the app.
- Authorisation: a contact can only watch journeys that include them. Check server-side.
- The email alert carries a status link; decide with me whether the link opens the app or a minimal read-only page. Do not add a web stack without approval.
- Handle stream disconnects and reconnect.

Tests: unauthorised watch is rejected; status change is delivered; reconnect works.
Acceptance: one phone plays traveller, another (or an emulator) plays contact; status changes appear live.
