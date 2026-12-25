import HintRelay
import SwiftUI

@main
struct HintRelayExampleApp: App {
    @State private var message = ""

    var body: some Scene {
        WindowGroup {
            VStack(spacing: 16) {
                if let project = HintRelayProject(projectKey: "example") {
                    FeedbackButton("Feedback", project: project) { destination in
                        message = "Feedback requested for \(destination.projectKey)."
                    }
                    .buttonStyle(.borderedProminent)
                    Text(message)
                }
            }
            .padding()
        }
    }
}
