# Task: alert delivery (email plus in-app)

Ask me first which email provider to use if none is chosen in `PROJECT_STATUS.md`. State the dependency, why, and the alternative before adding anything.

Requirements:
- Server sends email over HTTPS with a timeout and failure handling. API key stored as a Serverpod password and Cloud secret; never in code or logs.
- Alert contents per KNOWLEDGE_BASE section 6: user name, UTC timestamp, type, destination, coordinates plus map link, status link.
- Idempotent: write the `AlertEvent` row first (or atomically), skip if one already exists for this journey and alert type, record status (sent, failed). On failure schedule a retry with backoff and a cap.
- A "marked safe" follow-up message when the user later resolves an ALERTED journey.
- Never log full email bodies or addresses in plain logs beyond what is needed.
- Use a fake sender in tests; do not send real email from tests.

Tests: one alert per event under duplicate fires; failure then retry; fake sender receives the expected content.
Acceptance: with my approval, send one real alert to my own inbox and report the result honestly.
