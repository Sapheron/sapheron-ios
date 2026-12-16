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

let version = "2.0.1"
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
                      checksum: "13101943378df0185355983b940de79c08dcfd28f58b5e4f8050e97b430cde01"),
        .binaryTarget(name: "SapheronCalls", url: "\(base)/SapheronCalls.xcframework.zip",
                      checksum: "08d76f75bb12bf3e601ddc5d018e9bc25eca6b90c04465e5fa26cd812bf50700"),
        .binaryTarget(name: "SapheronNotificationService", url: "\(base)/SapheronNotificationService.xcframework.zip",
                      checksum: "acbdf530b64f7a86322013a1c6a46ecb228d84d8507f72e0df73c2adacd2fd15"),
    ]
)
