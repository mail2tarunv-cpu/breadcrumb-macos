import AppKit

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
        guard hasStableIdentity else { return false }

        let sameSession = processIdentifier != nil
            && record.processIdentifier != nil
            && processIdentifier == record.processIdentifier

        let savedDocument = normalized(record.documentURL)
        let currentDocument = normalized(documentURL)
        let savedTitle = normalized(record.windowTitle)
        let currentTitle = normalized(windowTitle)
        let savedTabTitle = normalized(record.selectedTabTitle)
        let currentTabTitle = normalized(selectedTabTitle)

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

        // Prefer the document identity. Across process relaunches, titles
        // can help recover context when URLs change during restoration.
        if let savedDocument, let currentDocument {
            if savedDocument == currentDocument { return true }
            if sameSession { return false }
            if let savedTabTitle, let currentTabTitle {
                return savedTabTitle == currentTabTitle
            }
            return false
        }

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

    private func normalized(_ value: String?) -> String? {
        guard let value else { return nil }

        let normalized = value
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "\n", with: " ")

        return normalized.isEmpty ? nil : normalized
    }
}
