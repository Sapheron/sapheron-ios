// swift-tools-version: 5.9
// Sapheron App Kit for iOS: the Sapheron chat box (chat, chatbot, AI agent,
// team and calls) drawn natively inside an iPhone or iPad app.
//
// Binary distribution: each module is a prebuilt xcframework attached to
// this repository's GitHub release of the same version.
import PackageDescription

let version = "1.0.1"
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
                      checksum: "c0fe277f7ef8460848d3dc8683f86a8ed8e2dcc5cb9e336cebf0c70e7140271b"),
        .binaryTarget(name: "SapheronCalls", url: "\(base)/SapheronCalls.xcframework.zip",
                      checksum: "b8a271e3cef9fd20cda0b28239385c21043da48150401cce02d2c1e52e201adc"),
        .binaryTarget(name: "SapheronWebRTC", url: "\(base)/SapheronWebRTC.xcframework.zip",
                      checksum: "f93565b9119e480612730d06509b0c9639c7ac43e03bdf2efb57a971268358c2"),
        .binaryTarget(name: "SapheronNotificationService", url: "\(base)/SapheronNotificationService.xcframework.zip",
                      checksum: "c89f94c104d4322dd4c3d9b86c474d6fa737752919996e42074907053c87733f"),
        // Sapheron's own libwebrtc build (audio only, from Chrome's stable
        // WebRTC branch). Its licences: THIRD_PARTY_LICENSES.md.
        .binaryTarget(name: "WebRTC", url: "\(base)/WebRTC.xcframework.zip",
                      checksum: "34fb8c220898a7633bffd58edcd1dc2667ac66f9be83b11a44b4758f03ce0e98"),
    ]
)
