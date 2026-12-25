import Foundation

/// A public destination for a feedback request. Never pass a privileged credential.
public struct HintRelayProject: Equatable, Sendable {
    public let projectKey: String

    public init?(projectKey: String) {
        let key = projectKey.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !key.isEmpty else { return nil }
        self.projectKey = key
    }
}
