# Task: authentication and trusted contacts

Scope: email sign-in with the Serverpod auth module, and the `contact` endpoint (add, list, remove) plus the matching Flutter screens (sign in, contacts list/add).

Requirements:
- Every endpoint checks the authenticated user server-side; users can only read or change their own contacts.
- Validate contact name and email at the boundary. Normalise emails.
- No secrets in code. Use Serverpod passwords for anything sensitive.
- Contacts do not receive anything yet; alerts come later.

Tests: unauthenticated access is rejected; user A cannot list or delete user B's contacts; invalid email is rejected.
Acceptance: sign up, sign in, add, list and remove a contact on a real device or emulator. State what you could not run.
