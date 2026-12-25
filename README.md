# HintRelay iOS SDK

Local Swift package for iOS 16 and later. The SwiftUI and UIKit triggers pass a validated project to your callback. The starter makes no network requests and contains no credentials.

## Try it locally

Open `Examples/HintRelayExample.xcodeproj` in Xcode, select an iOS simulator and run the example. It links the local package. Use Swift 6 or later to run the core tests.

```sh
swift test
xcodebuild -project Examples/HintRelayExample.xcodeproj -scheme HintRelayExample -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO build
```

See the [integration notes](docs/README.md) for SwiftUI, UIKit and release preparation.
