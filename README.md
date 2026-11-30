<p align="center">
  <img src="demo/assets/breadcrumb-header.svg" alt="Breadcrumb — Leave a thought where it happened. A contextual note attached to a window." width="960">
</p>

# Breadcrumb

**Leave a thought where it happened. Breadcrumb brings it back when you return.**

A native macOS utility for resuming interrupted work by leaving notes on the windows, documents and browser tabs you're working in. Instead of keeping a separate list of things to remember, Breadcrumb tries to bring the thought back into the context where it belongs.

macOS 14+ · Native Swift / SwiftUI / AppKit · Local-first development beta (0.11.4, build 8)

[Build from source](docs/GETTING_STARTED.md) · [Architecture](docs/ARCHITECTURE.md) · [Privacy](docs/PRIVACY.md) · [Testing](docs/RELIABILITY_CHECKLIST.md)

![macOS Build](https://github.com/mail2tarunv-cpu/breadcrumb-macos/actions/workflows/macos-build.yml/badge.svg?branch=main)

## The problem

You're refining a Figma screen, notice a spacing issue, and switch to another app to answer a message. By the time you return, you've forgotten what you intended to fix.

A conventional sticky note stores the thought, but not necessarily where it happened. Breadcrumb attaches it to the working context, so the note can disappear when you leave and return when you come back.

<p align="center">
  <img src="demo/assets/interaction.svg" alt="Concept diagram: capture a note in a design window, switch to another app, then return to see the note again." width="960">
</p>

*Illustration of the core interaction, not an application screenshot.*

## How it works

| Capture | Switch | Return |
| --- | --- | --- |
| Use the global capture shortcut, type a thought and press Return. | The note collapses into a small draggable micro-tab and hides when its context is no longer active. | Returning to a matching context reveals the note, positioned relative to the window. |

Notes can also be edited, marked done, snoozed, archived or recovered from a searchable Library. Choose document scope to follow the same URL across windows, or pause contextual overlays during presentations. Pick Up Where I Left Off summarizes relevant unfinished notes; crowded contexts can collapse into a stack.

## Designed to stay out of the way

- **Context over organization:** attach a thought to the work instead of first choosing a folder.
- **Fast capture:** a keyboard-driven composer keeps interruption short.
- **Minimal presence:** compact markers leave the underlying application usable.
- **Intentional resurfacing:** visibility depends on context, rather than a permanent floating desktop note.
- **Local-first:** no account or automatic upload of notes.

[Product scope](docs/PRODUCT.md) · [Interaction and design rationale](docs/DESIGN.md) · [Research and evaluation plan](docs/EVALUATION.md)

## Under the hood

<p align="center">
  <img src="demo/assets/architecture.svg" alt="macOS Accessibility and workspace events feed context snapshots, matching and overlay placement; note records are stored locally." width="860">
</p>

Breadcrumb combines native operating-system integration with a deliberately small interaction model.

| Engineering challenge | Implementation |
| --- | --- |
| Recognize a workspace | [Accessibility context observer](Breadcrumb/Services/ContextObserver.swift) reads available app, window and tab metadata. |
| Match saved notes | [ContextSnapshot](Breadcrumb/Models/ContextSnapshot.swift) compares context identity and available session metadata. |
| Keep position relative | [BreadcrumbRecord](Breadcrumb/Models/BreadcrumbRecord.swift) stores normalized window coordinates. |
| Manage native overlays | [OverlayManager](Breadcrumb/Overlay/OverlayManager.swift) controls visibility, positioning and stacks. |
| Recover local notes | [BreadcrumbStore](Breadcrumb/Services/BreadcrumbStore.swift) uses Codable, UserDefaults and a last-good backup. |

[Architecture and trade-offs](docs/ARCHITECTURE.md) · [Automated tests](BreadcrumbTests/BreadcrumbTests.swift) · [Manual reliability checklist](docs/RELIABILITY_CHECKLIST.md)

## Privacy and permissions

Breadcrumb uses macOS Accessibility permission to identify the working context. It does not require Screen Recording, an account or third-party analytics. Notes and available context metadata are stored locally. The current development build runs outside App Sandbox.

[What is stored and why](docs/PRIVACY.md)

## Project status and getting started

This is a development beta, not a notarized public release. Context recognition depends on metadata exposed by the target app; duplicate or reordered tabs and restored windows can be ambiguous. A public demo recording and externally distributable package are not currently available in this repository.

Developers with macOS 14+, Xcode and XcodeGen can [build from source](docs/GETTING_STARTED.md). The original signed installer is intended for the project author's development environment.

[Beta testing](docs/BETA_TESTING.md) · [Release checklist](docs/RELEASE_CHECKLIST.md) · [Changelog](CHANGELOG.md)

Designed and developed by [Tarun Venkatesan](https://tarunvenkatesan.com), with AI-assisted development.
