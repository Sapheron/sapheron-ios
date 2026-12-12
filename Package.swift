// swift-tools-version: 5.9
// Sapheron App Kit for iOS: the Sapheron chat box (chat, chatbot, AI agent,
// team and calls) drawn natively inside an iPhone or iPad app.
//
// Binary distribution: each module is a prebuilt xcframework attached to
// this repository's GitHub release of the same version.
import PackageDescription

let version = "1.0.3"
let base = "https://github.com/Sapheron/sapheron-ios/releases/download/\(version)"

let package = Package(
    name: "Sapheron",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "SapheronChat", targets: ["SapheronChat"]),
        .library(name: "SapheronCalls", targets: ["SapheronCalls", "SapheronChat"]),
        .library(name: "SapheronWebRTC", targets: ["SapheronWebRTC", "SapheronCalls", "SapheronChat", "WebRTC"]),
        .library(name: "SapheronNotificationService", targets: ["SapheronNotificationService"]),
    ],
    targets: [
        .binaryTarget(name: "SapheronChat", url: "\(base)/SapheronChat.xcframework.zip",
                      checksum: "8fe5f991b175cfa26fd8c0a1b84e00a3420b215df102f4ba842742285e226bc5"),
        .binaryTarget(name: "SapheronCalls", url: "\(base)/SapheronCalls.xcframework.zip",
                      checksum: "06ac11b8078c12bdf0f2e5b677a1b0fed3ab5e27188860b82d07a43f93b9125f"),
        .binaryTarget(name: "SapheronWebRTC", url: "\(base)/SapheronWebRTC.xcframework.zip",
                      checksum: "9732e7c79074098d413d34d3539904dc99bec254414c36dcafca1d3f7c19af0f"),
        .binaryTarget(name: "SapheronNotificationService", url: "\(base)/SapheronNotificationService.xcframework.zip",
                      checksum: "08035b311139cb0612434d3cd3a81d446bad392919cf7f8ef9a7d3fa84bc0543"),
        // Sapheron's own libwebrtc build (audio only, from Chrome's stable
        // WebRTC branch). Its licences: THIRD_PARTY_LICENSES.md.
        .binaryTarget(name: "WebRTC", url: "\(base)/WebRTC.xcframework.zip",
                      checksum: "34fb8c220898a7633bffd58edcd1dc2667ac66f9be83b11a44b4758f03ce0e98"),
    ]
)
