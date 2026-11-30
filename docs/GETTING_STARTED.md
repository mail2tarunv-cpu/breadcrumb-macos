# Build and run Breadcrumb

Requirements: macOS 14 or later, Xcode with command-line tools, and XcodeGen. Install XcodeGen with Homebrew:

```sh
brew install xcodegen
git clone https://github.com/mail2tarunv-cpu/breadcrumb-macos.git
cd breadcrumb-macos
xcodegen generate
open Breadcrumb.xcodeproj
```

Select the Breadcrumb scheme and My Mac destination. In Signing & Capabilities select your own development team if needed, then build and run. The repository's generated project defaults to the author's development team; do not assume that identity is available to you.

For an unsigned compilation check (not a distributable app):

```sh
xcodebuild -project Breadcrumb.xcodeproj -scheme Breadcrumb \
  -configuration Debug -destination 'platform=macOS' \
  CODE_SIGNING_ALLOWED=NO build
```

Replace the final build action with test to run the automated test suite.

## First run

Breadcrumb appears in the menu bar rather than a conventional main window. Enable Window Awareness (Accessibility) when prompted. Open another app, use the capture shortcut shown in Settings, type a note and press Return. Switch away and back to check whether the context is recognized.

## Maintainer installation and packaging

The existing scripts/install-local.sh uses the author's signing identity and replaces the installed development copy in /Applications. It also cleans old Breadcrumb build products. It is not a general-purpose installer.

The maintainer can use scripts/package-beta.sh to package a verified development build and checksum. External distribution requires Developer ID signing, notarization and clean-Mac Gatekeeper verification. No notarized download is offered here.

[Release checklist](RELEASE_CHECKLIST.md)
