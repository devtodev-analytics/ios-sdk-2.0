// swift-tools-version:5.9

import PackageDescription

let releaseVersion = "2.6.4"
let analyticsChecksum = "2fc46c0628c898a75d44c96236f8338a6469d2aba700550a9ccb9d8d96231045"
let messagingChecksum = "e7bedf71ee94dfa87a55d02bbd3dae45031448bddc53801b7d2565e5fe613237"

let releaseBase = "https://github.com/devtodev-analytics/ios-sdk-2.0/releases/download/v\(releaseVersion)"

let package = Package(
    name: "DTDAnalytics",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(
            name: "DTDAnalytics",
            targets: ["DTDAnalytics"]
        ),
        .library(
            name: "DTDMessaging",
            targets: ["DTDMessaging"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "DTDAnalytics",
            url: "\(releaseBase)/DTDAnalytics.xcframework.zip",
            checksum: analyticsChecksum
        ),
        .binaryTarget(
            name: "DTDMessaging",
            url: "\(releaseBase)/DTDMessaging.xcframework.zip",
            checksum: messagingChecksum
        )
    ]
)
