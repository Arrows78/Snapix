// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "Snapix",
    platforms: [.macOS(.v14)],
    targets: [
        // The app is almost all UI: types are @MainActor unless they say `nonisolated` (the pure logic and the background work).
        .executableTarget(name: "Snapix", path: "Sources/Snapix", swiftSettings: [.defaultIsolation(MainActor.self)]),
        // Swift Testing, for the logic that needs no screen. `Snapix --selftest` keeps the checks that draw and capture.
        .testTarget(name: "SnapixTests", dependencies: ["Snapix"], path: "Tests/SnapixTests")
    ]
)
