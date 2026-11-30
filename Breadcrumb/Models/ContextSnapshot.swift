import AppKit
import CryptoKit

struct ContextSnapshot: Equatable {
    let bundleIdentifier: String
    let applicationName: String
    let windowTitle: String?
    let windowFrame: CGRect?
    let processIdentifier: pid_t?
    let windowNumber: Int?
    let documentURL: String?
    let selectedTabTitle: String?
    let selectedTabIndex: Int?
    let isMinimized: Bool
    let displayIdentifier: String?

    init(
        bundleIdentifier: String,
        applicationName: String,
        windowTitle: String?,
        windowFrame: CGRect?,
        processIdentifier: pid_t? = nil,
        windowNumber: Int? = nil,
        documentURL: String? = nil,
        selectedTabTitle: String? = nil,
        selectedTabIndex: Int? = nil,
        isMinimized: Bool = false,
        displayIdentifier: String? = nil
    ) {
        self.bundleIdentifier = bundleIdentifier
        self.applicationName = applicationName
        self.windowTitle = windowTitle
        self.windowFrame = windowFrame
        self.processIdentifier = processIdentifier
        self.windowNumber = windowNumber
        self.documentURL = documentURL
        self.selectedTabTitle = selectedTabTitle
        self.selectedTabIndex = selectedTabIndex
        self.isMinimized = isMinimized
        self.displayIdentifier = displayIdentifier
    }

    var hasStableIdentity: Bool {
        guard !isMinimized,
              let frame = windowFrame,
              frame.width > 0,
              frame.height > 0 else {
            return false
        }

        return normalized(documentURL) != nil || normalized(windowTitle) != nil
    }

    func matches(_ record: BreadcrumbRecord) -> Bool {
        guard bundleIdentifier == record.bundleIdentifier else { return false }
        guard hasStableIdentity, record.hasStableContext else { return false }

        let sameSession = processIdentifier != nil
            && record.processIdentifier != nil
            && processIdentifier == record.processIdentifier

        let savedDocument = normalized(record.documentURL)
        let currentDocument = normalized(documentURL)
        let savedTitle = normalized(record.windowTitle)
        let currentTitle = normalized(windowTitle)
        let savedTabTitle = normalized(record.selectedTabTitle)
        let currentTabTitle = normalized(selectedTabTitle)

        // Explicit document scope follows the same URL across windows and tabs.
        // The default remains instance-specific to avoid showing notes in duplicate tabs.
        if record.effectiveAttachmentScope == .document {
            guard let savedDocument, let currentDocument else { return false }
            return savedDocument == currentDocument
        }

        // Within a process session, reject conflicting window/tab identities.
        // Accessibility does not expose a stable per-tab ID for every app;
        // an index is a conservative discriminator, not a persistent ID.
        if sameSession {
            if let savedWindow = record.windowNumber,
               let currentWindow = windowNumber,
               savedWindow != currentWindow {
                return false
            }
            if let savedIndex = record.selectedTabIndex,
               let currentIndex = selectedTabIndex,
               savedIndex != currentIndex {
                return false
            }
        }

        // A conflicting URL is stronger evidence than a shared title.
        // Missing document identity is ambiguous, so leave the note in the Library.
        if savedDocument != nil || currentDocument != nil {
            guard let savedDocument, let currentDocument else { return false }
            return savedDocument == currentDocument
        }

        // Without a document URL, do not infer a match across known process relaunches.
        if let savedProcess = record.processIdentifier, let currentProcess = processIdentifier,
           savedProcess != currentProcess { return false }

        // When both tab titles are available, a mismatch must not fall
        // through to a generic window title shared by unrelated tabs.
        if let savedTabTitle, let currentTabTitle {
            return savedTabTitle == currentTabTitle
        }

        if let savedTitle, let currentTitle {
            return savedTitle == currentTitle
        }

        return false
    }

    // Same identity discriminators used by the visibility debounce and return tracking.
    // Persist only a digest; this is data minimization, not encryption.
    var instanceKey: String {
        let parts = [bundleIdentifier, processIdentifier.map(String.init) ?? "",
                     windowNumber.map(String.init) ?? "", selectedTabIndex.map(String.init) ?? "",
                     normalized(documentURL) ?? "", normalized(documentURL) == nil ? (normalized(selectedTabTitle) ?? normalized(windowTitle) ?? "") : ""]
        let encoded = parts.map { "\($0.utf8.count):\($0)" }.joined()
        return SHA256.hash(data: Data(encoded.utf8)).map { String(format: "%02x", $0) }.joined()
    }

    private func normalized(_ value: String?) -> String? {
        guard let value else { return nil }

        let normalized = value
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "\n", with: " ")

        return normalized.isEmpty ? nil : normalized
    }
}
