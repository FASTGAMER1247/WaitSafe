# WaitSafe

**If you can't say you're safe, WaitSafe tells someone who can help.**

WaitSafe is a calm, high-contrast personal safety and journey check-in app built with **Flutter** and **Serverpod 4.2.0** (deployed on **Serverpod Cloud**).

> **Honesty Disclaimer:** Contacts will be alerted if you miss a check-in. WaitSafe supplements emergency services and does not replace them. Always call local emergency services in an immediate emergency.

## Live Deployment
- **Serverpod Cloud API:** `https://waitsafe.api.serverpod.space/`
- **Repository:** `https://github.com/FASTGAMER1247/WaitSafe`

## Quiet Luxury Screens (13/13)
Designed with a borderless, tonal hierarchy anchored by Cobalt Blue (`#233ED9`), light & true OLED dark themes (`ThemeMode.system`), and `Inter` typography with tabular numerals (`FontFeature.tabularFigures()`):

1. **Sign In** — Branded hero, Serverpod Email IDP auth, honest safety footer.
2. **Onboarding / Setup Checklist** — 3-step check: foreground location permission, first trusted contact, and honest safety notice acknowledgement.
3. **Home Hub** — Greeting & status pill, active/start journey card, Emergency Share card, Watch Journey Status, Recent Journeys list, and 4-tab bottom navigation (`Home`, `Live Map`, `Contacts`, `Profile`).
4. **New Journey** — Destination, ETA pills (`15/30/60/120 min`), check-in interval (`10/15/30 min`), grace window (`2/5/10 min`), selectable contact chips with initials avatars.
5. **Active Journey** — Live semantic state header, 1s tabular countdown, `I'm safe`, `I've arrived safely`, `View Route Details`, `Cancel Journey`, and `Emergency Share`.
6. **Check-In Prompt** — Grace Amber full-screen prompt with live tabular countdown, accessible `I'm safe` button, and `I've arrived at destination`.
7. **Alert Triggered** (`ALERTED`) — High-contrast red state with real `AlertEvent` delivery log (`Email & Live Stream`) and `I'm Safe — Cancel Alert`.
8. **Safe Arrival** (`ARRIVED`) — Confirmation view showing real `check-ins`, `pings`, and `alerts` counts from `getTimeline(journeyId)`.
9. **Route Details** — Chronological timeline of `CheckIn`, `LocationPing`, and `AlertEvent` rows with journey duration and summary metrics.
10. **Live Map** — Coordinate-based active journey view with foreground GPS, accuracy, UTC timestamp, manual refresh, and copyable Google Maps link.
11. **Trusted Contacts** — Watch Your Contacts live list, initials avatar cards with `EMAIL & LIVE STREAM` badges, and modal bottom sheet to add contacts.
12. **Contact Status** — Real-time Serverpod `watch()` stream with live status pill, demo-mode banner, tabular countdown, and last-known GPS card.
13. **Profile & Settings + System Status** — Hackathon Demo Mode toggle (`20s` check-in / `10s` grace), Setup Checklist link, read-only System Status view (`client.ping` latency, Plan B scheduler info, scoped journey counts), honesty notice, and Sign Out.

## How Serverpod Powers WaitSafe
- **Typed Endpoints & ORM:** `JourneyEndpoint` (`create`, `start`, `confirmSafe`, `arrive`, `cancel`, `getActive`, `listRecent`, `getTimeline`), `ContactEndpoint`, `EmergencyEndpoint`, `LocationEndpoint`, `StatusEndpoint` (`getSnapshot`, `getLatestLocation`, `listWatchingJourneys`, `watch`), and `PingEndpoint`.
- **Plan B Periodic Server Check:** Serverpod Cloud Starter plan does not initialize Future Calls (`Bad state: FutureCalls is not initialized.`). WaitSafe uses a 15-second `Timer.periodic` in `lib/server.dart` that calls `DeadlineChecker.processOverdueJourneys(session)` against `nextDeadlineAt` in PostgreSQL with idempotent `AlertEvent` keys (`journeyId, type, deadlineKey`).
- **Live Streaming:** `StatusEndpoint.watch(journeyId)` streams authorized `Journey` updates to trusted contacts in real time.
- **Auth:** `serverpod_auth_idp_server` / `serverpod_auth_idp_flutter` with server-side ownership and trusted-contact email authorization checks on every protected action.
- **Email Alerts:** Resend email sender (`EmailAlertService`) with `[DEMO]` labelling in Demo Mode.
- **Cloud Hosting:** Deployed to Serverpod Cloud (`https://waitsafe.api.serverpod.space/`).

## Setup & Verification
```bash
# Flutter app
cd WaitSafe/waitsafe_flutter
flutter pub get
flutter analyze --no-pub
flutter test
flutter run

# Serverpod server (requires local config/passwords.yaml and Docker Postgres for integration tests)
cd WaitSafe/waitsafe_server
dart analyze
dart test test/unit
serverpod generate
serverpod cloud deploy
```

## Demo Steps (Hackathon Demo Mode)
1. Sign in and open **Profile → Hackathon Demo Mode** (`ON`). This compresses timings to **20s check-in / 10s grace** and labels alerts `[DEMO]`.
2. Start a new journey with a trusted contact selected (for Resend without a verified domain, use your own account email as the trusted contact).
3. Watch the live countdown hit the **Check-In Prompt** (`GRACE`), let it expire to trigger the **Alert Triggered** state + `[DEMO]` email, or tap **I'm safe** / **I've arrived safely** to view the **Safe Arrival** summary and **Route Details** timeline.

## Known Limitations & Production Path
- **Starter Plan Scale-to-Zero:** Serverpod Cloud Starter disables Future Calls; Plan B's 15s in-server timer works while the container is alive. Production deployments should use Growth+ with durable Future Calls.
- **Email Only (MVP):** Alerts deliver via email and live in-app stream. SMS delivery (e.g., Twilio/MSG91) and native push notifications (FCM/APNs) are the recommended production path.
- **Map View:** Uses live coordinates + copyable Google Maps link instead of a bundled map SDK to avoid extra API-key setup risk.
- **Location Privacy:** Foreground GPS pings only while the journey screen is open.
