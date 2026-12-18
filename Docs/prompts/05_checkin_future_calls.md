# Task: F2 check-in deadlines, grace period, ETA overdue

PREREQUISITE: PROJECT_STATUS.md must show future calls VERIFIED on the deployed plan, or an approved fallback. If neither, stop and ask.

Implement scheduling using the approved mechanism:
- On `start` and on every `confirmSafe`: schedule the next check-in deadline (identifier = journey id).
- On deadline fire: re-read the journey from the DB. If not ACTIVE, exit without effect. Else move to CHECKIN_DUE, then GRACE, and schedule grace expiry.
- On grace expiry fire: re-read; if still GRACE, move to ALERTED and trigger alert sending (next prompt; stub allowed).
- Also schedule an ETA-overdue check: if the ETA plus grace has passed and the journey is not terminal, alert.
- Stale or duplicate fires must be harmless. Do not rely on cancelling scheduled calls.
- Use the shared transition class from task 04. All times UTC.

Tests: stale deadline after confirmSafe does nothing; duplicate fire does not double-transition; arrive before grace expiry prevents the alert; ETA overdue triggers once.
Acceptance: demonstrate on the deployed instance (or say you could not) that a missed check-in reaches ALERTED with the app killed.
