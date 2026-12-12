// swift-tools-version: 5.9
// Sapheron App Kit for iOS: the Sapheron chat box (chat, chatbot, AI agent,
// team and calls) drawn natively inside an iPhone or iPad app.
//
// Binary distribution: each module is a prebuilt xcframework attached to
// this repository's GitHub release of the same version.
import PackageDescription

let version = "1.0.4"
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
                      checksum: "b0110616defdc3e737ba3ea1e35de1e0a5b386b6aba6f9afd58cfda52098123e"),
        .binaryTarget(name: "SapheronCalls", url: "\(base)/SapheronCalls.xcframework.zip",
                      checksum: "edd48492dba55746e7b7d92d80e765eeba67f508a441d40a6782805ca3f48586"),
        .binaryTarget(name: "SapheronWebRTC", url: "\(base)/SapheronWebRTC.xcframework.zip",
                      checksum: "10db6c42463e957c4d183a92f730caeeac79b2b6bbff4b85f17acf46a25534bf"),
        .binaryTarget(name: "SapheronNotificationService", url: "\(base)/SapheronNotificationService.xcframework.zip",
                      checksum: "e80ff60dc286d6b5853fe4a12c89e305643efb5f03ca5284b3247a51f9917d4a"),
        // Sapheron's own libwebrtc build (audio only, from Chrome's stable
        // WebRTC branch). Its licences: THIRD_PARTY_LICENSES.md.
        .binaryTarget(name: "WebRTC", url: "\(base)/WebRTC.xcframework.zip",
                      checksum: "34fb8c220898a7633bffd58edcd1dc2667ac66f9be83b11a44b4758f03ce0e98"),
    ]
)
