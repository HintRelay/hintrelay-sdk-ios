#if os(iOS)
import SwiftUI
import UIKit

@MainActor
public struct FeedbackButton: View {
    private let title: LocalizedStringKey
    private let project: HintRelayProject
    private let onOpen: (HintRelayProject) -> Void

    public init(
        _ title: LocalizedStringKey,
        project: HintRelayProject,
        onOpen: @escaping (HintRelayProject) -> Void
    ) {
        self.title = title
        self.project = project
        self.onOpen = onOpen
    }

    public var body: some View {
        Button(title) { onOpen(project) }
    }
}

@MainActor
public func makeFeedbackButton(
    title: String,
    project: HintRelayProject,
    onOpen: @escaping (HintRelayProject) -> Void
) -> UIButton {
    let action = UIAction(title: title) { _ in onOpen(project) }
    return UIButton(type: .system, primaryAction: action)
}
#endif
