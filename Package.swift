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
            url: "https://github.com/contentsquare/ios-ui-core-sdk/releases/download/0.3.1/package.zip",
            checksum: "ec9ba2948792542e10223ad981ca1d800501433e83b6f7af271cd40122a653f4"
    )
    ],
    swiftLanguageVersions: [.v5]
)
