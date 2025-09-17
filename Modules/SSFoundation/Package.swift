// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SSFoundation",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "SSFoundation",
            targets: ["SSFoundation"]),
    ],
    targets: [
        .target(
            name: "SSFoundation"),
        .testTarget(
            name: "SSFoundationTests",
            dependencies: ["SSFoundation"]
        ),
    ]
)
