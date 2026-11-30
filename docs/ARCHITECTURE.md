# Architecture

![Breadcrumb architecture](../demo/assets/architecture.svg)

## Native modules

| Module | Responsibility |
| --- | --- |
| [App](../Breadcrumb/App) | Lifecycle, menu bar, settings and application activation |
| [HotKeyManager](../Breadcrumb/Services/HotKeyManager.swift) | Global keyboard capture |
| [ContextObserver](../Breadcrumb/Services/ContextObserver.swift) | Accessibility metadata, window geometry and available document/tab identity |
| [ContextSnapshot](../Breadcrumb/Models/ContextSnapshot.swift) | Context matching |
| [BreadcrumbRecord](../Breadcrumb/Models/BreadcrumbRecord.swift) | Note state and window-relative anchor |
| [OverlayManager](../Breadcrumb/Overlay/OverlayManager.swift) | AppKit floating panels, visibility, collision handling, stacks and resurfacing |
| [Composer](../Breadcrumb/Composer) | Keyboard-first capture |
| [History](../Breadcrumb/History) | Searchable Library |
| [BreadcrumbStore](../Breadcrumb/Services/BreadcrumbStore.swift) | Codable records in UserDefaults with last-good recovery |
| [PermissionManager](../Breadcrumb/Services/PermissionManager.swift) | Accessibility permission |
| [Diagnostics](../Breadcrumb/Diagnostics) | Local troubleshooting and reduced support summaries |

## Context identity

A snapshot must have a usable non-minimized window and document or window identity. Matching checks the application bundle identifier first. Within a process session, conflicting known window numbers or tab indexes are rejected. Document URLs take precedence; mismatched or missing URLs do not fall back to titles. A title-only context with a known different process is not automatically restored. The optional document scope follows the same URL across windows and tabs; the default preserves instance specificity.

This is a heuristic, not a permanent OS-level document ID. Tab indexes may change when tabs move or reorder; identical titles across sessions can be ambiguous. The default may hide a valid note after a tab moves; choose document scope in the note editor to follow a URL, including its duplicate tabs. Return tracking uses a session-aware hashed key; it may reset across relaunches. The Library provides access to saved records even when automatic matching cannot resolve their context.

## Geometry

Capture stores normalized x/y coordinates within the target window, clamped to its bounds. Rendering reconstructs the position from the current window geometry. Non-finite values fall back to the midpoint. Window movement, resizing, collision management and multiple-display behaviour need both model tests and real macOS testing.

## Persistence

The store encodes records using Codable and saves to UserDefaults. Before a valid save replaces the primary value, the last valid primary is retained as a recovery backup. If primary decoding fails, a valid backup can restore it. This is local recovery, not cloud backup or guaranteed protection against all corruption.

## Technology choices

SwiftUI provides the composer, editor, Library, settings and onboarding. AppKit provides floating panels and window control. Accessibility and NSWorkspace supply available context signals; Carbon hot keys support global capture. The current implementation does not use SwiftData or Screen Recording.

[Privacy](PRIVACY.md) · [Reliability checklist](RELIABILITY_CHECKLIST.md)

## Refresh and visibility

Workspace activation triggers refresh. The fallback timer runs at 350 ms with tolerance and skips when no active records or presentation mode is enabled. Unknown or transitioning contexts hide overlays rather than carrying them into another application. These changes require live macOS testing and Instruments profiling; no performance gain is claimed.
