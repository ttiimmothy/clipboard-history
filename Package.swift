// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "clipboard_history",
    platforms: [
        .macOS(.v13)
    ],
    dependencies: [
    .package(
        url: "https://github.com/stephencelis/SQLite.swift",
        from: "0.15.3"
        )
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .executableTarget(
            name: "clipboard_history",
            dependencies: [
                .product(
                    name: "SQLite",
                    package: "SQLite.swift"
                )
            ]
        ),
        .testTarget(
            name: "clipboard_historyTests",
            dependencies: ["clipboard_history"]
        ),
    ],
    swiftLanguageModes: [.v6],
)
