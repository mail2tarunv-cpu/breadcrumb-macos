# Changelog

## November 30, 2026 — evaluation and foreground safety

- Require a fresh target snapshot outside Breadcrumb's own UI instead of trusting an earlier window snapshot.
- Added research references, a proposed evaluation protocol and portfolio release checklist.

## November 30, 2026 — context and privacy hardening

- Added explicit document scope, stronger mismatch handling and session-aware return tracking.
- Hide overlays on ambiguous transitions; add presentation pause and plain JSON export.
- Reduce fallback refresh frequency; bound and hash return history.
- Filter deleted records from recovery backup and add regression tests.

These are source changes; native behaviour and performance require manual validation.

## November 30, 2026 — documentation and reliability maintenance

- Updated the README to reflect the source version (0.11.4, build 8).
- Added explanatory product and architecture graphics.
- Updated setup, design, architecture and beta documentation.
- Updated colour persistence tests for the current palette and legacy migrations.
- Tightened context matching for conflicting known identities within a session.

## October 3, 2026 — visual refinement

- Refined compact marker presentation and colour palette spacing.
- Adjusted composer focus behaviour and simplified marker expansion.

See the [commit history](https://github.com/mail2tarunv-cpu/breadcrumb-macos/commits/main/) for details. This is a development log, not a public release history.
