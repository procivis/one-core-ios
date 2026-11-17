// swift-tools-version: 5.5
import PackageDescription

// BEGIN_CORE_SDK_CONFIG
let coreUrl = "https://onesdk.blob.core.windows.net/core-sdk/141461/ios/ProcivisOneCore.xcframework.zip"
let coreSha256 = "6a53542603741179f0d77ccc934f3c161bde1915d934cfb4a9aa020b27a23f13"
let ffiUrl = "https://onesdk.blob.core.windows.net/core-sdk/141461/ios/ProcivisOneCoreFFI.xcframework.zip"
let ffiSha256 = "92fcf4bfde02d2de45d1cd41183eb9f74034a89166198fa53f336906af919376"
// END_CORE_SDK_CONFIG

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
            url: coreUrl,
            checksum: coreSha256
        ),
        .binaryTarget(
            name: "ProcivisOneCoreFFI",
            url: ffiUrl,
            checksum: ffiSha256
        ),
    ]
)
