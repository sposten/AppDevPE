// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "Snippets",
    platforms: [.iOS(.v18)],
    products: [.library(name: "Snippets", targets: ["Snippets"])],
    targets: [
        .target(name: "Snippets", swiftSettings: [.defaultIsolation(MainActor.self)]),
    ]
)
