// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "SideShift",
    platforms: [.iOS(.v15), .macOS(.v12)],
    products: [
        // `import SideShift`. The usual product.
        .library(name: "SideShift", targets: ["SideShift"]),
        // `import SideShiftSDK`: the same SDK, for an app whose own module is named SideShift.
        .library(name: "SideShiftSDK", targets: ["SideShiftSDK"]),
    ],
    targets: [
        .target(name: "SideShiftSDK", path: "Sources/SideShiftSDK", resources: [.copy("PrivacyInfo.xcprivacy")]),
        .target(name: "SideShift", dependencies: ["SideShiftSDK"], path: "Sources/SideShift"),
        .testTarget(name: "SideShiftTests", dependencies: ["SideShiftSDK"], path: "Tests/SideShiftTests"),
        .testTarget(name: "SideShiftImportTests", dependencies: ["SideShift"], path: "Tests/SideShiftImportTests"),
    ]
)
