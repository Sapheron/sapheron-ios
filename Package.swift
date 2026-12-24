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

let version = "2.0.2"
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
                      checksum: "ae10ee9126bb22a7d250ab3d6704f5de73853bf4a67145f6ff1fb5b5477653d7"),
        .binaryTarget(name: "SapheronCalls", url: "\(base)/SapheronCalls.xcframework.zip",
                      checksum: "ab6bb722bcc54405e52a4139d9c7f6b6fb090997250bee5f0bf7f549f5c1f9c2"),
        .binaryTarget(name: "SapheronNotificationService", url: "\(base)/SapheronNotificationService.xcframework.zip",
                      checksum: "4def24cb5283525477fd4a6210387a788252d84b610231fb9571980ed51279ee"),
    ]
)
