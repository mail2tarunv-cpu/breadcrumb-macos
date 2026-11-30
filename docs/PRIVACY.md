# Breadcrumb Privacy

Breadcrumb is designed as a local-first macOS utility.

## Stored locally

Breadcrumb stores:

- breadcrumb text
- application name and bundle identifier
- focused window title
- document URL when an app exposes one through Accessibility
- selected tab title/index when available
- window-relative marker position
- breadcrumb color
- archive/snooze state
- timestamps
- local diagnostics

## Permissions

Breadcrumb uses macOS Accessibility permission to identify the active window and available context metadata.

Breadcrumb does not use Screen Recording in the current version.

## Network

The current version has:

- no user account
- no analytics SDK
- no ad SDK
- no automatic upload of notes or diagnostics

## Diagnostics

Context Diagnostics can contain technical context used to explain matching behavior.

The separate **Copy Support Summary** action is intentionally reduced. It includes:

- Breadcrumb version/build
- macOS version
- Accessibility permission state
- diagnostic event counts
- recent diagnostic event categories and summaries

It omits breadcrumb note text and detailed diagnostic payloads.

## Deletion

Deletion filters removed records from the recovery slot on a successful save. This is not forensic secure erasure; older backups, exports and diagnostic entries may still contain metadata.

## Controls

The menu bar offers Pause Contextual Notes (Presentation), which hides contextual overlays until resumed. It does not prevent disclosure if you manually open the Library or composer. Export Notes writes plain JSON to a location you choose; it includes note text and context metadata. Import is not implemented yet. Notes are not encrypted by Breadcrumb.

Return history stores hashed context keys, retains up to 500 entries for 30 days, and retires the old raw URL/title history. Hashes are not encryption. Newly written matching and editor diagnostics omit note text; older diagnostics can be cleared from the diagnostics view.
