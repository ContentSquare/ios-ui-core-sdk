// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "ContentsquareUICore",
    platforms: [
        .iOS(.v13),
        .macCatalyst(.v13),
    ],
    products: [
        .library(name: "ContentsquareUICore", targets: [
            "__ContentsquareUICore",
        ]),
    ],
    dependencies: [
        .package(url: "https://github.com/ContentSquare/apple-core-sdk.git", .upToNextMinor(from: "0.2.3")),
    ],
    targets: [
        .target(
            name: "__ContentsquareUICore",
            dependencies: [
                .product(name: "ContentsquareCore", package: "apple-core-sdk"),
                "ContentsquareUICore",
            ]
        ),
        .binaryTarget(
            name: "ContentsquareUICore",
            url: "https://github.com/contentsquare/ios-ui-core-sdk/releases/download/0.4.0-alpha.2/package.zip",
            checksum: "c9f4b1f1659b7d7b137e8bdd9be743311a09e15ff993cbd3e1c4c834b0029c24"
    )
    ],
    swiftLanguageVersions: [.v5]
)
