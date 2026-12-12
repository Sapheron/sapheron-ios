// swift-tools-version: 5.9
// Sapheron App Kit for iOS: the Sapheron chat box (chat, chatbot, AI agent,
// team and calls) drawn natively inside an iPhone or iPad app.
//
// Binary distribution: each module is a prebuilt xcframework attached to
// this repository's GitHub release of the same version.
import PackageDescription

let version = "1.0.2"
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
                      checksum: "2a54ba79ad19e7b625bee326f2663b1ede3394f65b9243502ca87990f93dd39d"),
        .binaryTarget(name: "SapheronCalls", url: "\(base)/SapheronCalls.xcframework.zip",
                      checksum: "608774e17c1b6899dcbd8367a62614ef3ba443d3baa32e9bf2bea957f8102e6f"),
        .binaryTarget(name: "SapheronWebRTC", url: "\(base)/SapheronWebRTC.xcframework.zip",
                      checksum: "1abd93fe96e80ad0b8b91cedf9a7a4454e1a36e23f20a724d4a27ecf860acbe0"),
        .binaryTarget(name: "SapheronNotificationService", url: "\(base)/SapheronNotificationService.xcframework.zip",
                      checksum: "301def0e9212176d43cafa10a8b0ed9028b8f94c3475347d750a71907174f013"),
        // Sapheron's own libwebrtc build (audio only, from Chrome's stable
        // WebRTC branch). Its licences: THIRD_PARTY_LICENSES.md.
        .binaryTarget(name: "WebRTC", url: "\(base)/WebRTC.xcframework.zip",
                      checksum: "34fb8c220898a7633bffd58edcd1dc2667ac66f9be83b11a44b4758f03ce0e98"),
    ]
)
