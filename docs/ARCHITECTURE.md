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

A snapshot must have a usable non-minimized window and document or window identity. Matching checks the application bundle identifier first. Within a process session, conflicting known window numbers or tab indexes are rejected. Document URLs take precedence when available; after relaunch, a matching tab title can recover a context when a URL has changed. When document information is absent, available tab titles and then window titles provide fallback identity.

This is a heuristic, not a permanent OS-level document ID. Tab indexes may change when tabs move or reorder; identical titles across sessions can be ambiguous. The conservative within-session policy may hide a valid note after a tab moves. The Library provides access to saved records even when automatic matching cannot resolve their context.

## Geometry

Capture stores normalized x/y coordinates within the target window, clamped to its bounds. Rendering reconstructs the position from the current window geometry. Non-finite values fall back to the midpoint. Window movement, resizing, collision management and multiple-display behaviour need both model tests and real macOS testing.

## Persistence

The store encodes records using Codable and saves to UserDefaults. Before a valid save replaces the primary value, the last valid primary is retained as a recovery backup. If primary decoding fails, a valid backup can restore it. This is local recovery, not cloud backup or guaranteed protection against all corruption.

## Technology choices

SwiftUI provides the composer, editor, Library, settings and onboarding. AppKit provides floating panels and window control. Accessibility and NSWorkspace supply available context signals; Carbon hot keys support global capture. The current implementation does not use SwiftData or Screen Recording.

[Privacy](PRIVACY.md) · [Reliability checklist](RELIABILITY_CHECKLIST.md)
