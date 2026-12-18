# Task: F1 journey mode and the server-side state machine

Implement `journey.create`, `start`, `confirmSafe`, `arrive`, `cancel`, `getActive`.

Requirements:
- Put the transition rules in one pure, unit-testable class (input: current state plus event, output: new state or a rejection). It must match `context.yaml` > `state_machine` exactly. Endpoints and future calls both call it.
- Only one non-terminal journey per user; creating another is rejected with a clear error.
- Terminal states (ARRIVED, CANCELLED) accept no further events.
- Validate ETA is in the future and the interval and grace values are within sane bounds; at least one contact is selected.
- Do not schedule future calls here; that is the next task. Leave a clearly marked seam.

Tests: every allowed transition, every disallowed transition, one-active-journey rule, terminal-state immutability.
Acceptance: a user can create and start a journey from the app in about 30 seconds (Flutter screen may be minimal).
