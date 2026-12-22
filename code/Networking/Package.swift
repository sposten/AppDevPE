// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "ItemLookup",
    platforms: [.iOS(.v18), .macOS(.v15)],
    products: [.library(name: "ItemLookup", targets: ["ItemLookup"])],
    targets: [
        .target(name: "ItemLookup"),
        .testTarget(name: "ItemLookupTests", dependencies: ["ItemLookup"]),
    ]
)
