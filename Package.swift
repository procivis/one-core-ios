// swift-tools-version: 5.5
import PackageDescription

let package = Package(
    name: "ProcivisOneCore",
    platforms: [
        .iOS(.v15),
    ],
    products: [
        .library(
            name: "ProcivisOneCore",
            targets: ["ProcivisOneCore", "ProcivisOneCoreFFI"]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "ProcivisOneCore",
            url: "https://onesdk.blob.core.windows.net/core-sdk/141461/ios/ProcivisOneCore.xcframework.zip",
            checksum: "6a53542603741179f0d77ccc934f3c161bde1915d934cfb4a9aa020b27a23f13"
        ),
        .binaryTarget(
            name: "ProcivisOneCoreFFI",
            url: "https://onesdk.blob.core.windows.net/core-sdk/141461/ios/ProcivisOneCoreFFI.xcframework.zip",
            checksum: "92fcf4bfde02d2de45d1cd41183eb9f74034a89166198fa53f336906af919376"
        ),
    ]
)
