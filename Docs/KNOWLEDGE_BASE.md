# KNOWLEDGE_BASE.md: WaitSafe

> Domain and technical knowledge for agents. Each fact carries a status:
> **[VERIFIED]** run or read in this repo/session, **[DOCS]** reported from official docs in an earlier session but not re-checked, **[DESIGN]** a decision we made, **[UNKNOWN]** needs checking.
> Do not upgrade a status without evidence. Re-verify [DOCS] items before relying on them.

## 1. Product in one paragraph
A traveller starts a journey (destination text, ETA, check-in interval, trusted contacts). The server schedules check-in deadlines. Missed check-in, then grace period, then the server alerts contacts with the last known location. The phone may be dead; the alert still fires. WaitSafe supplements emergency services and never promises safety. [DESIGN]

## 2. Glossary
| Term | Meaning |
|---|---|
| Journey | One trip with destination, ETA, contacts, and a state |
| Check-in | A "confirm you're safe" request with a deadline |
| Grace period | Extra time after a missed deadline before alerting |
| Alert | Notification to trusted contacts (email plus in-app) |
| Emergency share | Manual immediate alert with last known location |
| Last known location | Latest `LocationPing` stored on the server |
| Demo mode | Compressed timings (about 20s check-in, about 10s grace) for the demo video |
| Idempotent | Safe to run twice with the same result (no double alert) |

## 3. Core design rules
1. Server owns all state transitions; phone sends events only. [DESIGN]
2. Scheduled tasks never trust their own schedule: on fire, re-read the journey and exit if resolved or already alerted. [DESIGN]
3. One `AlertEvent` row per alert, written before or atomically with sending, so a retry cannot double-send. [DESIGN]
4. UTC everywhere in storage and logic; convert only in the UI. [DESIGN]
5. Location: foreground pings only. The last ping is what makes the demo moment ("phone is off, alert still has a location"). [DESIGN]
6. UI copy never says "you are protected". Say "contacts will be alerted if you miss a check-in". [DESIGN]

## 4. Serverpod facts (all [DOCS] unless noted; verify against the version you pin)
- Future calls are methods on a class extending `FutureCall`; first parameter is a `Session`; other parameters must be serializable.
- Scheduled calls live in the database and survive restarts.
- Execution is at-least-once, so calls must be idempotent.
- An `identifier` can group a journey's calls so they can be cancelled together.
- Scheduled times resolve to UTC.
- Retries are the developer's job: if a send fails, schedule a new call.
- On Serverpod Cloud, future calls reportedly require the Growth or Enterprise plan and do not work on projects that scale to zero. **Top risk. [UNKNOWN until tested]**
- Docs differ between Serverpod 3.x and 4.x (for example how future calls are defined and registered). Pin one version.
- `serverpod generate` regenerates client and protocol code; `serverpod start` runs the server and regenerates on save.
- Secrets: `passwords.yaml` stays local; set the same values in Cloud with `scloud password set`.
- A first deploy with a web build can time out on slow links; `scloud launch --timeout 600` was suggested.
- Exact current CLI commands and plan limits: [UNKNOWN], check the official Serverpod Cloud docs.
- On Serverpod Cloud, Starter ($5/mo) uses scale-to-zero and disables Future Calls; Growth ($20/mo + usage) and Enterprise ($799/mo + usage) support them. An in-server periodic fallback would also pause on scale-to-zero. **Top risk. [DOCS, unverified until Dec 20 deploy test]**

## 5. Flutter facts
- Use the generated `waitsafe_client`; never hand-write HTTP calls to your own backend. [DESIGN]
- Use one state-management approach only. [DESIGN]
- Foreground location with a package such as `geolocator`; local notifications for check-in prompts. Package choice and versions: [UNKNOWN] until added.
- Open locations via a maps link (`https://maps.google.com/?q=lat,lng` style) instead of embedding a map. [DESIGN]
- Request permissions in context with a clear explanation; handle denial. [DESIGN]

## 6. Alert content (what a contact must receive)
User name, timestamp (UTC plus local display), alert type (missed check-in, ETA overdue, manual), destination if any, last known coordinates plus map link, journey status link. A later "marked safe" email resolves false alarms. [DESIGN]

## 7. Demo script (target under 60 seconds)
1. Enable demo mode. Start a journey with one contact.
2. Show the check-in prompt; ignore it.
3. Switch the phone off (or kill the app).
4. Grace period expires; the contact's inbox shows the alert with location.
5. Show the Serverpod Cloud deployment and the `AlertEvent` row. Say: "the server did this, not the phone."

## 8. Common pitfalls
- Double alerts from at-least-once execution: guard with state check plus `AlertEvent`.
- Scheduling in local time: use UTC.
- Forgetting Cloud secrets: set every password before the first full deploy.
- Editing generated client code: it will be overwritten.
- Building on future calls before testing them on the deployed plan.
- Scope creep: F1-F3 first.
- Assuming a free email tier sends to any address without a verified domain (e.g. Resend's `onboarding@resend.dev` only delivers to your own registered account email). [DOCS]

## 9. Checklists
**Compliance (from the event rules):** registered; followed all Flutter Gwalior socials; solo; one project; Flutter; Serverpod backend and DB; deployed on Serverpod Cloud; submitted 20-26 Dec; README explains how Serverpod powers the app.
**Submission pack:** repo link, deployed backend URL, demo video, README, short pitch with the honesty disclaimer.

## 10. Sources to check (do not trust memory)
Serverpod docs (future calls, streaming, auth, Cloud plans and CLI); Serverpod Cloud plans page; chosen email provider's free-tier docs; Flutter Gwalior event page for any rule updates.
