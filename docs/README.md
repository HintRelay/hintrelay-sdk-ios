# Integration notes

Add the local Swift package in Xcode and import `HintRelay`. Validate a public project key once. Pass your localized title and a handler to the trigger.

```swift
if let project = HintRelayProject(projectKey: "example") {
    FeedbackButton("Feedback", project: project) { destination in
        // Open the host application's feedback form.
    }
}
```

For UIKit use `makeFeedbackButton(title:project:onOpen:)` on the main actor. Keep service credentials off the device.

Review changes weekly. Before the first Swift Package Manager release, confirm licensing, compatibility and documentation. Tag the tested commit with a semantic version. No release is published by CI.
