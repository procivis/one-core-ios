// swift-tools-version: 5.5
import PackageDescription

// BEGIN_CORE_SDK_CONFIG
let coreUrl = "https://onesdk.blob.core.windows.net/core-sdk/145656/ios/ProcivisOneCore.xcframework.zip"
let coreSha256 = "124309c0352e2be775a3bec389a6527b1be4e684631a8157d74956beccb175c8"
let ffiUrl = "https://onesdk.blob.core.windows.net/core-sdk/145656/ios/ProcivisOneCoreFFI.xcframework.zip"
let ffiSha256 = "cd803a2bad8171a145f4b244d177fe7a78b85c06912998a5924fcacbd19998da"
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
