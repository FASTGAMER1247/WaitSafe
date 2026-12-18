# Task: data models

Implement the draft models from `context.yaml` > `data_model` and PRD section 9 as `.spy.yaml` files in `waitsafe_server`: User, TrustedContact, Journey, JourneyContact, CheckIn, LocationPing, AlertEvent.

Requirements:
- Journey has an enum state matching `context.yaml` > `state_machine.states`.
- All timestamps are UTC DateTime. Add indexes only where a query needs them (for example Journey by userId and state, AlertEvent by journeyId and type).
- AlertEvent supports idempotency: a unique constraint or equivalent so the same alert type cannot be recorded twice for the same journey and deadline.
- Run `serverpod generate` and create the migration. Do not edit generated code. Do not apply migrations anywhere except local without asking.

Acceptance: generation and local migration succeed; a short test inserts and reads a Journey; report real command output.
