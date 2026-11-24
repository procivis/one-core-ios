// swift-tools-version: 5.5
import PackageDescription

// BEGIN_CORE_SDK_CONFIG
let coreUrl = "https://onesdk.blob.core.windows.net/core-sdk/143385/ios/ProcivisOneCore.xcframework.zip"
let coreSha256 = "eaa4a7cbb28b73bed433445e621696070e21f7b392ed5e03175298b1b508dd12"
let ffiUrl = "https://onesdk.blob.core.windows.net/core-sdk/143385/ios/ProcivisOneCoreFFI.xcframework.zip"
let ffiSha256 = "e045574f87e69d0e1fbf11cee12e2b751fa04356f4a6f5cc68f4adfef60cee6c"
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
