// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "HintRelay",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "HintRelay", targets: ["HintRelay"])
    ],
    targets: [
        .target(name: "HintRelay"),
        .testTarget(name: "HintRelayTests", dependencies: ["HintRelay"])
    ]
)
