# Design and interaction

Breadcrumb should feel like a quiet macOS utility, not a second workspace.

## Core interaction

![Capture, switch and return](../demo/assets/interaction.svg)

Capture with a global shortcut, type a thought, and save it with Return. Shift + Return adds a new line; Escape cancels. A compact draggable micro-tab represents the saved thought. Opening a marker reveals an editable note; leaving the context hides the marker. Returning to a matching context can restore it.

## Decisions

| Decision | Rationale |
| --- | --- |
| Window-relative placement | Preserve the spatial relationship to work when windows move or resize. |
| Compact micro-tabs | Keep notes available without covering the work. |
| Six standard accent colours | Support lightweight visual differentiation without complex organization. |
| Keyboard-first composer | Reduce the interruption cost of capturing a thought. |
| Context-dependent visibility | Avoid displaying unrelated notes above other applications. |
| Library and lifecycle | Give users an explicit recovery path, search, done, snooze and archive states. |
| Native materials and semantic colours | Keep the utility consistent with macOS appearance. |

These are design intentions and implemented interaction patterns, not measured usability outcomes. See the [manual reliability checklist](RELIABILITY_CHECKLIST.md) for behaviours that still require verification on a Mac.

## Attachment scope

The default is the captured window/tab context. When a document URL is available, the editor menu can switch to Follow document across windows. This intentionally includes duplicate tabs with the same URL. Pause Contextual Notes hides overlays during presentations; the Library remains available.
