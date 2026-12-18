# WaitSafe: Tech Stack

*Companion to the WaitSafe PRD. Flutter Hackathon 2.0, solo build, 20 to 26 Dec 2026.*

## 1. Stack at a Glance

| Layer | Choice | Why |
| --- | --- | --- |
| Mobile client | Flutter (Dart), Android first | Hackathon requires Flutter only |
| Backend framework | Serverpod (Dart) | Mandatory; same language as the client, generated type-safe client |
| Hosting | Serverpod Cloud (`scloud` CLI) | Mandatory; non-deployed projects are rejected |
| Database | PostgreSQL via Serverpod ORM | Journeys, contacts, check-ins, alerts |
| Scheduling | Serverpod future calls | Check-in deadlines and alert escalation on the server |
| Realtime | Serverpod streaming | Live status for the contact view |
| Auth | Serverpod auth module (email sign-in) | Fastest path to working accounts |
| Alert delivery | Transactional email API plus in-app notification | Guaranteed channel without SMS cost |
| Device features | Location and local notifications packages | Location pings, check-in prompts |

## 2. Architecture

```
+--------------------+        generated client         +---------------------------+
|   Flutter app      | <----------------------------> |   Serverpod server        |
| (traveller and     |   endpoints + streaming         |  endpoints, journey state |
|  contact views)    |                                 |  machine, future calls    |
+--------------------+                                 +-------------+-------------+
        |                                                            |
  local notifications                                  +-------------+-------------+
  location pings                                       |  PostgreSQL (Serverpod)   |
                                                       |  + email API (HTTP)       |
                                                       +---------------------------+
                                                          hosted on Serverpod Cloud
```

The phone only sends events (“safe”, “arrived”, “cancel”, location ping). All state transitions and alert decisions happen on the server, so the alert works even if the phone is dead.

## 3. Critical Constraint: Future Calls on Serverpod Cloud

The core of WaitSafe depends on future calls, so check this **before Dec 20**.

The current Serverpod docs say that on Serverpod Cloud, future calls are available only on the **Growth and Enterprise plans**, and are not supported on projects that scale to zero when idle. The Starter plan (which the docs describe as having a one-month free trial) may therefore not support them. Confirm on the Cloud plans page and in the console whether future calls work on your plan.

**Decision path:**

1. Check the plans page and test a trivial future call on a hello-world deploy on Dec 18 to 20.
2. If it works on your plan: proceed with the design below.
3. If it does not: either upgrade (look for hackathon credits or ask the organisers), or use the fallback.

**Fallback (unverified, test before relying on it):** store `nextDeadlineAt` in the database and run a short-interval periodic check inside the server process that finds overdue journeys and runs the same alert logic. This keeps the state machine on the server, but is only reliable if the server stays running, so test it on the deployed instance.

## 4. Backend (Serverpod)

### Project structure

- `waitsafe_server`: endpoints, models (`.spy.yaml`), future calls, business logic
- `waitsafe_client`: generated, do not edit
- `waitsafe_flutter`: the app

### Key Serverpod features used

| Feature | Used for |
| --- | --- |
| Endpoints | `journey`, `contact`, `location`, `emergency` APIs |
| Models and ORM | Type-safe data classes and database tables from `.spy.yaml` files |
| Future calls | Check-in deadline, grace expiry, arrival-overdue alert |
| Streaming | `status.watch` for live contact view |
| Auth module | Sign-up, sign-in, session handling |
| Passwords (`passwords.yaml`) | Email API key and other secrets, never committed |

### Future call design rules

- A future call is a method on a class that extends `FutureCall`; the first parameter is a `Session` and other parameters must be serializable.
- Scheduled calls are stored in the database, so they survive server restarts.
- Execution is at-least-once, so **every call must be idempotent**: on firing, re-read the journey from the database and do nothing if it is already resolved or the alert was already sent.
- Use an `identifier` (for example the journey ID) to group a journey’s scheduled calls so they can be cancelled together.
- Scheduled times resolve to UTC; store and compare timestamps in UTC and convert only in the UI.
- Retries are your responsibility: if a send fails, schedule a new call.

### Alert sending

- Call a transactional email provider over HTTPS from the server (using the Dart `http` package). Pick one with a usable free tier and test with real inboxes early.
- Store the API key as a Serverpod password and as a Cloud secret.
- Log each attempt in an `AlertEvent` row with status, so sending can be made idempotent and demoed.

## 5. Flutter Client

| Concern | Approach |
| --- | --- |
| Backend access | Generated Serverpod client in `waitsafe_client` |
| State management | One approach only (Riverpod or Provider); pick the one you already know |
| Location | A location package (for example `geolocator`) with foreground pings only |
| Check-in prompts | Local notifications package plus an in-app prompt screen |
| Maps (optional) | Open location in the maps app via a link instead of embedding a map |
| Target | Android real device for testing; iOS only if time allows |

Keep the UI to the 8 screens in the PRD. Avoid heavy dependencies.

## 6. Deployment (Serverpod Cloud)

Commands per current Serverpod Cloud docs (verify against the version you install):

```
dart pub global activate serverpod_cloud_cli
scloud auth login
scloud launch              # creates the Cloud project and first deploy
scloud password set <name> # store secrets such as the email API key
scloud deploy              # every later release
scloud deployment show     # watch rollout
```

Notes:

- A first upload that includes a web build can time out on slow connections; retry with a higher timeout, for example `scloud launch --timeout 600`.
- Passwords in `passwords.yaml` stay on your machine and are not deployed, so set each one as a Cloud secret.
- Deploy a hello-world on **Dec 20** and redeploy often. Point the Flutter app at the Cloud API URL for release builds.

## 7. Local Development Setup

- Flutter SDK and Dart (use the version the Serverpod docs require)
- Docker (Serverpod projects ship with a `docker-compose.yaml` for local Postgres)
- Serverpod CLI; `serverpod start` runs the server and regenerates code on save, otherwise run `serverpod generate`
- Android device or emulator, plus an email provider test account
- Git repository with the README explaining how Serverpod powers the app

## 7a. Version Pinning

Serverpod’s docs differ between 3.x and 4.x (for example how future calls are defined and registered). Pin the Serverpod version created by your project, and follow the docs for **that** version only.

## 8. Decisions and Open Items

| Item | Status |
| --- | --- |
| Future calls supported on my Cloud plan | **Verify first** (see section 3) |
| Email provider | To choose (free tier, deliverability) |
| State management library | To choose |
| Contacts: email only, or app plus email | Assumed email plus optional app view (per PRD) |
| Android only vs iOS too | Assumed Android only |
| SMS | Out of scope; mention as production path |

## 9. Dependency Risks

| Risk | Mitigation |
| --- | --- |
| Future calls unavailable on chosen Cloud plan | Verify on Dec 18 to 20; upgrade or use the polling fallback |
| Docs mismatch between Serverpod versions | Pin one version and follow its docs |
| Email deliverability | Test early with real inboxes; in-app alert as backup |
| Location permission variance across devices | Foreground pings only; handle denial gracefully |
| Secrets missing in Cloud | Set every password with `scloud password set` before the first full deploy |
