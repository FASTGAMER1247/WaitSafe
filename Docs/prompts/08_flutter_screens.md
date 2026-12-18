# Task: Flutter screens

Build or finish the 8 screens in PRD section 12 against the generated client: sign in, home, contacts, new journey, active journey, check-in prompt, contact status view (placeholder until task 09), settings (demo toggle, safety disclaimer).

Requirements:
- One state-management approach (ask which if not chosen). Presentation, state and data layers separated.
- Handle loading, empty, error and offline states on every screen.
- Check-in prompt: full screen, one very large "I'm safe" button, plus a local notification when due.
- Copy follows the honesty rules: "contacts will be alerted if you miss a check-in", never "you are protected". Show the disclaimer in Settings and on first run.
- Accessibility: labels, contrast, large touch targets, dynamic font scale.
- No heavy dependencies; state each new one before adding.

Acceptance: `flutter analyze` clean, widget tests for the check-in prompt and new-journey form, manual run on a real Android device (report or say not run).
