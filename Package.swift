// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "UnityClipboard",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "UnityClipboard",
            targets: ["UnityClipboardWrapper"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/onesdkspm/UnityBridge.git", from: "2.0.3"),
    ],
    targets: [
        // ========== Wrapper Target（统一管理系统依赖）==========
        .target(
            name: "UnityClipboardWrapper",
            dependencies: [
                .byName(name: "UnityClipboard"),
                .product(name: "UnityBridge", package: "UnityBridge"),
            ],
            path: "UnityClipboardWrapper",
            linkerSettings: [
                // iOS 系统框架
                .linkedFramework("UIKit"),
                
                // 系统库
            ]
        ),
        
        // ========== Binary Frameworks ==========
        .binaryTarget(
            name: "UnityClipboard",
            url: "https://yw-depot-nexus.100bt.com/repository/onesdk-ios-trunk/spm/UnityClipboard/2.0.3-dev-1482218/UnityClipboard.xcframework.zip",
            checksum: "e838a5348b10447057686b5fb23820f89bc4db73a90b280443ffd0c14a1102ca"
        )
    ]
)
