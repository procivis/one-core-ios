// swift-tools-version: 5.5
import PackageDescription

// BEGIN_CORE_SDK_CONFIG
let coreUrl = "https://onesdk.blob.core.windows.net/core-sdk/145017/ios/ProcivisOneCore.xcframework.zip"
let coreSha256 = "f18192f447f6df8ea0f2bc3c64e5a7d41e29e804ad159bd3b5072b7aa3c2a212"
let ffiUrl = "https://onesdk.blob.core.windows.net/core-sdk/145017/ios/ProcivisOneCoreFFI.xcframework.zip"
let ffiSha256 = "fac6eaf59e376fac6e67d92405af70d0d31096081fa7d3953b77be71c34902c7"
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
