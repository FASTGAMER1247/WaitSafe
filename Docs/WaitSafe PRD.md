# WaitSafe: Product Requirements Document

*A safer way to get home. Journey check-in and trusted-contact alerts.*

**Author:** Janu | **Event:** Flutter Hackathon 2.0 (Flutter Gwalior, powered by Serverpod) | **Build window:** 20 to 26 Dec 2026 | **Status:** Draft v1

## 1. Overview

WaitSafe lets a person travelling alone start a “journey”, name a destination and expected arrival time, and choose trusted contacts. The app asks the user to confirm they are safe at intervals. If a check-in is missed and the grace period expires, the **server** alerts the trusted contacts with the last known location. The alert does not depend on the user’s phone still being on, charged or connected.

**One-line pitch:** If you can’t say you’re safe, WaitSafe tells someone who can help.

## 2. Problem

People travelling alone, especially late at night, want someone they trust to know about their journey and to be alerted if something goes wrong. Existing options either need the user to act during an emergency (when they may be unable to) or rely on the phone being functional. Most phone-only solutions fail silently when the phone dies, loses signal or is taken.

## 3. Goals and Non-Goals

### Goals

- G1: Reliably notify trusted contacts when a check-in is missed, with server-side logic that works even if the phone is offline.
- G2: Let a user start a journey in under 30 seconds.
- G3: Clearly demonstrate how Serverpod powers the product (scheduled tasks, database, streaming, auth) for hackathon judges.
- G4: Ship a stable, deployed, demoable MVP on Serverpod Cloud within the submission window.

### Non-Goals (explicitly out of scope)

- Predicting dangerous routes or scoring “risky zones”.
- Guaranteeing safety or replacing emergency services (police, ambulance).
- Continuous background GPS tracking.
- Real SMS delivery (documented as the production path only).
- Group or team features, payments, social features.

## 4. Target Users

| Persona | Description | Key need |
| --- | --- | --- |
| **Traveller** (primary) | Student, hostel resident or commuter travelling alone, often at night | Quick setup, low friction, peace of mind |
| **Trusted contact** (secondary) | Family member or friend | Know if the traveller is safe or late, get clear alerts with location |

## 5. User Stories

**Traveller**

- As a traveller, I can sign in and add trusted contacts so that the right people are notified.
- As a traveller, I can start a journey with a destination, expected arrival time and chosen contacts.
- As a traveller, I am prompted to confirm “I’m safe” at intervals and can do so in one tap.
- As a traveller, I can end the journey when I arrive, or cancel it.
- As a traveller, I can trigger an emergency share manually with one button.

**Trusted contact**

- As a contact, I receive an alert if the traveller misses a check-in and the grace period ends.
- As a contact, I can see the journey status (Active, Late, Alerted, Arrived) and the last known location.

## 6. MVP Features and Requirements

### F1: Journey Mode (P0)

- Create a journey: destination (free text), expected arrival time, check-in interval, selected trusted contacts.
- Only one active journey per user at a time.
- Journey ends via “I’ve arrived”, “Cancel”, or reaching ALERTED.
- Acceptance: a user can create and start a journey in 30 seconds or less; journey and contacts persist in the Serverpod database.

### F2: Safety Check-ins and Alert Workflow (P0, core feature)

- The server schedules each check-in deadline using Serverpod future calls.
- The app shows a check-in prompt (and a local notification) when a check-in is due.
- Confirming safe resets the next deadline.
- If not confirmed by the deadline, the journey enters a **grace period**. If still unconfirmed at the end of the grace period, the server sends alerts to all selected contacts.
- When any scheduled task fires, it **re-checks the journey state in the database** and does nothing if the journey is already resolved. Tasks are not cancelled, they are made harmless.
- Also alert if the expected arrival time passes plus a grace window and the user hasn’t ended the journey.
- Acceptance: with the phone switched off after journey start, contacts still receive the alert within 15 seconds of the grace period expiring.

### F3: Emergency Sharing (P0)

- One prominent button sends an immediate alert with the last known location to the journey’s trusted contacts (or, with no active journey, to all saved contacts).
- The alert includes: user name, timestamp, last known location (coordinates plus map link), journey destination if any.
- Acceptance: tapping the button results in contacts being notified in under 10 seconds on a working connection.

### F4: Contact Status View (P1)

- A contact opens a link or the app and sees the live journey status and last known location.
- Live updates use Serverpod streaming where the contact is in the app.

### F5: Demo Mode (P1)

- A settings toggle that compresses timings (for example check-in every 20 seconds, grace period 10 seconds) so the full missed-check-in to alert flow can be shown in under a minute.

## 7. Journey State Machine

```
PLANNED -> ACTIVE -> CHECK-IN DUE -> GRACE PERIOD -> ALERTED
              |            |              |
              +------------+--------------+--> ARRIVED / CANCELLED
```

| State | Entered when | Exits when |
| --- | --- | --- |
| PLANNED | Journey created, not started | User starts it, or cancels |
| ACTIVE | Journey started, check-in scheduled | Deadline reached, user arrives, or cancels |
| CHECK-IN DUE | Check-in deadline reached | User confirms (back to ACTIVE) or grace period begins |
| GRACE PERIOD | Check-in unconfirmed | User confirms (back to ACTIVE) or grace expires (ALERTED) |
| ALERTED | Grace expired, contacts notified | User marks safe or arrived (resolution recorded) |
| ARRIVED / CANCELLED | User ends journey | Terminal |

All transitions are made server-side. The phone only sends events (“safe”, “arrived”, “cancel”, “location ping”).

## 8. Technical Architecture

| Layer | Choice | Purpose |
| --- | --- | --- |
| Client | Flutter (Android first, test on a real device) | UI, local notifications, location pings |
| Backend | Serverpod (Dart) | Endpoints, business logic, state machine |
| Scheduling | Serverpod future calls | Check-in deadlines, grace expiry, arrival-overdue alerts |
| Database | Serverpod ORM with PostgreSQL | Users, contacts, journeys, check-ins, alerts |
| Realtime | Serverpod streaming | Live status to contact view |
| Auth | Serverpod authentication module | Sign-in for travellers (and contacts using the app) |
| Alert delivery | Email (assumed default) plus in-app notification | Guaranteed alert channel; SMS is the documented production path |
| Hosting | **Serverpod Cloud (mandatory)** | Backend deployment |

**Assumption to confirm:** contacts receive an email alert with a status link (guaranteed channel), and can optionally use the app for live status. The alternative is app-only contacts, which is simpler but requires them to install the app.

Exact Serverpod Cloud CLI commands, limits and free-tier restrictions should be verified against official Serverpod docs before the build starts.

## 9. Data Model (draft)

| Model | Key fields |
| --- | --- |
| **User** | id, authUserId, name, email, createdAt |
| **TrustedContact** | id, ownerId, name, email, appUserId (optional), createdAt |
| **Journey** | id, userId, destination, expectedArrival, checkInIntervalSec, graceSec, state, lastCheckInAt, nextDeadlineAt, startedAt, endedAt |
| **JourneyContact** | id, journeyId, contactId |
| **CheckIn** | id, journeyId, requestedAt, confirmedAt (nullable), result |
| **LocationPing** | id, journeyId, lat, lng, accuracy, recordedAt |
| **AlertEvent** | id, journeyId, type (missed check-in, overdue, manual), sentAt, channel, status |

## 10. API Surface (draft Serverpod endpoints)

- `journey.create`, `journey.start`, `journey.confirmSafe`, `journey.arrive`, `journey.cancel`, `journey.getActive`
- `contact.add`, `contact.list`, `contact.remove`
- `location.ping` (called while the app is open and at each check-in)
- `emergency.trigger`
- `status.watch` (streaming, for contact view)

## 11. Location Approach

- No continuous background tracking in the MVP.
- Send a location ping when the journey starts, at each check-in, on manual emergency trigger, and periodically while the app is in the foreground.
- The server stores the latest ping so the alert carries a real location even if the phone later dies.
- Request location permission with a clear in-app explanation of why.

## 12. Screens

1. Sign in / sign up
2. Home (start journey, emergency button, contacts shortcut)
3. Trusted contacts (add, list, remove)
4. New journey (destination, ETA, interval, contacts)
5. Active journey (status, “I’m safe” button, “I’ve arrived”, cancel, countdown)
6. Check-in prompt (full screen, large “I’m safe” button)
7. Contact status view (status, last location, timeline)
8. Settings (demo mode, about and safety disclaimer)

## 13. Safety, Privacy and Honesty

- Plain-language disclaimer in-app and in the pitch: WaitSafe supplements emergency services and does not replace them. It does not guarantee safety.
- Collect only what is needed: location is shared only with the contacts chosen for a journey.
- Contacts are told who added them and why before receiving alerts (the invite email carries this).
- Location pings are deleted (or anonymised) after the journey is resolved, within a defined retention window.
- Avoid false confidence: the UI says “contacts will be alerted if you miss a check-in”, never “you are protected”.

## 14. Success Metrics

For the hackathon, success is judged mainly by the demo and the submission checks:

| Metric | Target |
| --- | --- |
| Backend deployed and reachable on Serverpod Cloud | Yes, verified on release build |
| End-to-end flow (journey, missed check-in, alert received) in demo mode | Under 60 seconds |
| Alert fires with phone switched off | Works reliably in 5 of 5 test runs |
| Setup time for a new journey | 30 seconds or less |
| Crash-free test runs on a real device | 100% across final test pass |

## 15. Timeline

| Date | Milestone |
| --- | --- |
| 18 to 19 Dec | Register, follow all Flutter Gwalior socials (mandatory), create Serverpod project, work through tutorial, finalise this PRD |
| 20 Dec | **Deploy hello-world backend to Serverpod Cloud**; submission period opens |
| 21 to 22 Dec | Auth, data models, contacts, journey mode, core Flutter screens |
| 23 Dec | Check-in future calls, grace period and alert workflow (the heart of the project) |
| 24 Dec | Emergency sharing, contact status view, streaming |
| 25 Dec | UI polish, real-device testing, demo mode, record demo video |
| 26 Dec | Final deploy, README, submit early (not at the deadline) |

## 16. Risks and Mitigations

| Risk | Impact | Mitigation |
| --- | --- | --- |
| Serverpod Cloud deployment issues discovered late | Rejection | Deploy a hello-world on 20 Dec; redeploy often |
| Future-call timing or duplicate firing | Missed or double alerts | Re-check state in the database on every fire; make alert sending idempotent |
| Email deliverability (spam, provider setup) | Alert not seen | Use a reliable provider; test with real inboxes early; in-app alert as backup |
| Location permissions and battery settings vary by OS | Weak location data | Limit to foreground and check-in pings; handle denial gracefully |
| Scope creep for a solo build | Unfinished core | Hard cut-line: F1 to F3 first, F4 and F5 only if time remains |
| False alarms annoy contacts | Loss of trust | Grace period, clear “I’m safe” resolution message to contacts |

## 17. Hackathon Compliance Checklist

- [ ] Registered for the event
- [ ] Followed Flutter Gwalior on every social platform (mandatory rule)
- [ ] Individual participation only; one project submitted
- [ ] Built with Flutter
- [ ] Serverpod used for backend APIs and database
- [ ] Backend deployed on Serverpod Cloud (mandatory)
- [ ] Submitted within 20 to 26 Dec 2026
- [ ] README explains how Serverpod powers the app

## 18. Open Questions

1. Do trusted contacts need to install the app, or is an email with a status link enough? (Current assumption: email alert plus optional in-app view.)
2. Which email provider will be used for alerts, and what are its free-tier limits?
3. Is the app Android-only for the demo, or also iOS?
4. What are Serverpod Cloud’s current limits for scheduled tasks and streaming?
