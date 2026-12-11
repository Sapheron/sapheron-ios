// swift-tools-version: 5.9
// Sapheron App Kit for iOS: the Sapheron chat box (chat, chatbot, AI agent,
// team and calls) drawn natively inside an iPhone or iPad app.
//
// Binary distribution: each module is a prebuilt xcframework attached to
// this repository's GitHub release of the same version.
import PackageDescription

let version = "1.0.0"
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
                      checksum: "9a486568b75014d93e34a8996cc45ad31c1fae55695ddb48953ba344f4e131fe"),
        .binaryTarget(name: "SapheronCalls", url: "\(base)/SapheronCalls.xcframework.zip",
                      checksum: "43e83c84e2d693099c1f52502655cf4622c4d93e738abbf3c6878da3fd1f5f7f"),
        .binaryTarget(name: "SapheronWebRTC", url: "\(base)/SapheronWebRTC.xcframework.zip",
                      checksum: "1c64a5e600cb4bff4494e9e8cb4d6c0027346c76b75be111f33ea66a1417dd18"),
        .binaryTarget(name: "SapheronNotificationService", url: "\(base)/SapheronNotificationService.xcframework.zip",
                      checksum: "8775f1449ddf7ac73a9e13445e91b8ebd154a68721fbe070fba1940933d948aa"),
        // Sapheron's own libwebrtc build (audio only, from Chrome's stable
        // WebRTC branch). Its licences: THIRD_PARTY_LICENSES.md.
        .binaryTarget(name: "WebRTC", url: "\(base)/WebRTC.xcframework.zip",
                      checksum: "34fb8c220898a7633bffd58edcd1dc2667ac66f9be83b11a44b4758f03ce0e98"),
    ]
)
