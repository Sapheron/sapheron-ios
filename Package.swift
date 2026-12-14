// swift-tools-version: 5.9
// Sapheron App Kit for iOS: the Sapheron chat box (chat, chatbot, AI agent,
// team and calls) drawn natively inside an iPhone or iPad app.
//
// Binary distribution: each module is a prebuilt xcframework attached to
// this repository's GitHub release of the same version.
//
// No WebRTC here (since 2.0.0): the call engine, Sapheron's own WebRTC build,
// is the separate package github.com/Sapheron/sapheron-ios-webrtc, so an app
// that already has WebRTC (flutter_webrtc, for example) can use calls with
// its own engine, without two "WebRTC" targets.
import PackageDescription

let version = "2.0.0"
let base = "https://github.com/Sapheron/sapheron-ios/releases/download/\(version)"

let package = Package(
    name: "Sapheron",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "SapheronChat", targets: ["SapheronChat"]),
        .library(name: "SapheronCalls", targets: ["SapheronCalls", "SapheronChat"]),
        .library(name: "SapheronNotificationService", targets: ["SapheronNotificationService"]),
    ],
    targets: [
        .binaryTarget(name: "SapheronChat", url: "\(base)/SapheronChat.xcframework.zip",
                      checksum: "c813614a0ca35f49dcb47093765af1f7179a956deaa19bc7c2ce753564e12b5b"),
        .binaryTarget(name: "SapheronCalls", url: "\(base)/SapheronCalls.xcframework.zip",
                      checksum: "3afe1f51d2afefdc42f01041f35aa81c68478a3bde075655a9001548ecefe07d"),
        .binaryTarget(name: "SapheronNotificationService", url: "\(base)/SapheronNotificationService.xcframework.zip",
                      checksum: "3cf50f9d3d0b90a9d44d3243644a5e398e75db9fd2861e34864e0406a0a39b09"),
    ]
)
