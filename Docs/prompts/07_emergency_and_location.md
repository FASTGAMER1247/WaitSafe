# Task: F3 emergency share and location pings

Implement `location.ping` and `emergency.trigger` plus the Flutter side.

Requirements:
- Foreground pings only: at journey start, at each check-in, on emergency, and periodically while the app is open. No background tracking.
- Server stores pings and exposes the latest for alerts. Validate lat/lng ranges and accuracy.
- `emergency.trigger` alerts the active journey's contacts immediately; with no active journey, all saved contacts. Uses the same idempotent alert path as task 06 (type = manual; rate-limit repeated presses to avoid spam).
- Ask for location permission in context with a clear explanation; handle denial by sending the alert without coordinates and saying so in the message.
- Retention: add a cleanup that deletes or anonymises pings after the journey is resolved plus a stated window (propose the window; I approve).

Tests: range validation, latest-ping selection, emergency with and without an active journey, denial path, rate limit.
Acceptance: pressing the button delivers an alert in under 10 seconds on a working connection (report measured time or say not measured).
