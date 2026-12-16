# Sapheron App Kit for iOS

The Sapheron chat box drawn natively inside your iPhone or iPad app: the same box key, chat, chatbot, AI agent, team and calls as on your website. It is not a web view.

- iOS 16 or later. Xcode 16 or later.
- Prebuilt xcframeworks for devices and the Simulator (Apple silicon and Intel), built with library evolution.
- Apple frameworks only; calls use Sapheron's own WebRTC build.

| Product | What it is |
|---|---|
| `SapheronChat` | The chat. It needs nothing else. |
| `SapheronCalls` | Voice calls, with CallKit or the kit's own call screen. Add a call engine: `SapheronWebRTC` from [sapheron-ios-webrtc](https://github.com/Sapheron/sapheron-ios-webrtc), or your own. |
| `SapheronWebRTC` (package `sapheron-ios-webrtc`, since 2.0.0) | The call engine: Sapheron's own WebRTC build (audio only, Opus) and its adapter. |
| `SapheronNotificationService` | A small helper for a Notification Service Extension: badge, grouping and the business as sender. |

## Install

### Swift Package Manager

In Xcode, choose **File → Add Package Dependencies**, enter

```
https://github.com/Sapheron/sapheron-ios
```

choose **Up to Next Major Version** from `2.0.1`, and add the products you need to your app target (`SapheronNotificationService` goes to your Notification Service Extension).

Or in a `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/Sapheron/sapheron-ios", exact: "2.0.1"),
    // The call engine, same version (leave it out if the app has its own WebRTC):
    .package(url: "https://github.com/Sapheron/sapheron-ios-webrtc", exact: "2.0.1"),
],
targets: [
    .target(name: "MyApp", dependencies: [
        .product(name: "SapheronChat", package: "sapheron-ios"),
        .product(name: "SapheronCalls", package: "sapheron-ios"),
        .product(name: "SapheronWebRTC", package: "sapheron-ios-webrtc"),
    ]),
]
```

### Manual (xcframeworks)

1. Download the zips from the [release](https://github.com/Sapheron/sapheron-ios/releases/latest) and unzip them.
2. Drag the xcframeworks into your project and add them to your app target with **Embed & Sign**:
   - the chat: `SapheronChat.xcframework`;
   - calls, in addition: `SapheronCalls.xcframework`, `SapheronWebRTC.xcframework` and `WebRTC.xcframework`;
   - in a Notification Service Extension: `SapheronNotificationService.xcframework` (embedded in the app, linked by the extension).
3. Each zip's SwiftPM checksum is in `Package.swift` of the same version.

## Use it

```swift
import SapheronChat

// At launch
Sapheron.configure(boxKey: "wc_…")

// Optional: a signed-in user. The JWT is signed on YOUR server with the box's identity secret.
try await Sapheron.login(userId: "u_42", token: jwt)
Sapheron.setTokenProvider { userId in await myServer.freshChatToken(for: userId) }
Sapheron.updateUser(name: "Asha", email: "asha@example.com", fields: ["plan": "gold"])
// Tags and labels your server signed for this user (after login), sent exactly as given:
// tagsHash = hex HMAC-SHA256(identity secret, userId + "\ntags:" + tags.joined(",") + "\nlabels:" + labels.joined(","))
Sapheron.updateUser(tags: ["plan-pro"], labels: ["Pro", "iOS"], tagsHash: signedHash)
// Their picture, for the team's Inbox: a public https link (a new link, e.g. ?v=2,
// to change it), a photo from the phone, or the `picture` claim in the signed token
// (which wins over the link).
Sapheron.updateUser(avatarURL: URL(string: "https://cdn.example.com/u/42.jpg"))
Sapheron.setAvatar(photo)               // UIImage (or setAvatar(data:)): sent after their first message

// Show it
Sapheron.present()                      // full screen (a sheet on iPad)
Sapheron.present(message: "Order #123") // opens with words already typed
SapheronChatView()                      // or inside your own SwiftUI screen (an iPad side panel)
Sapheron.setDraft("Order #123")         // words in its box, without opening anything
Sapheron.setLauncherVisible(true)       // a floating chat button in the box's own look

// Badge and events
for await n in Sapheron.unreadCount { badge = n }
Sapheron.onEvent { event in … }         // opened, closed, messageSent, callStarted, callEnded, tokenFailed, appCheckFailed …

// Look
Sapheron.setTheme(SapheronTheme(accent: .indigo, scheme: .dark, font: .rounded, corners: .soft))
Sapheron.setLocale(Locale(identifier: "ar"))
Sapheron.setWords(["send": "Send it"])

// Sign out. This phone stops getting the chat's notifications first.
await Sapheron.logout()
```

## What your app needs

### Info.plist

Add only the keys for the features your box uses:

| Key | Why |
|---|---|
| `NSMicrophoneUsageDescription` | Voice notes and calls |
| `NSCameraUsageDescription` | Taking a photo or video in the chat |
| `NSLocationWhenInUseUsageDescription` | When the visitor taps "Share location" |
| `NSContactsUsageDescription` | Not needed for the contact picker. Add it only if your app reads contacts itself. |

Photos come from the system photo picker, which needs no photo-library permission.

### App check (App Attest)

- If the box has **App check** turned on (Sapheron panel → Apps), add the capability **App Attest**. The entitlement is `com.apple.developer.devicecheck.appattest-environment`.
  - Use `production` for TestFlight and App Store builds.
  - Use `development` for builds run from Xcode.
- Register the app in the panel with its Team ID and bundle ID.
- On the Simulator, App Attest is not available. Turn App check off for test boxes.

### Notifications

1. Add the **Push Notifications** capability.
2. Upload your APNs key (`.p8`) in the panel → Apps.
3. Hand the kit the token and the pushes:

```swift
func application(_ a: UIApplication, didRegisterForRemoteNotificationsWithDeviceToken t: Data) {
    Sapheron.setPushToken(t)              // env is taken from the build; pass environment: to force one
}
// UNUserNotificationCenterDelegate
func userNotificationCenter(_ c: UNUserNotificationCenter, willPresent n: UNNotification) async -> UNNotificationPresentationOptions {
    Sapheron.isSapheronPush(n.request.content.userInfo) ? Sapheron.presentationOptions(for: n.request.content.userInfo) : [.banner]
}
func userNotificationCenter(_ c: UNUserNotificationCenter, didReceive r: UNNotificationResponse) async {
    // A tap opens the chat; "Reply" and "Mark as read" work without opening the app.
    _ = await Sapheron.handleNotificationResponse(r)
}
```

The Reply and Mark as read buttons need the Notification Service Extension below
(it tags each message notification with the kit's `sph-message` category).

#### Badge and grouping (optional): a Notification Service Extension

1. Add a Notification Service Extension target.
2. Link `SapheronNotificationService` to it.
3. Turn on an **App Group** that the app and the extension share.
4. Pass the group to `SapheronOptions(appGroup:)` in the app, and use it in the extension:

```swift
import SapheronNotificationService

final class NotificationService: UNNotificationServiceExtension {
    override func didReceive(_ r: UNNotificationRequest, withContentHandler done: @escaping (UNNotificationContent) -> Void) {
        if SapheronNotificationService.handle(r, appGroup: "group.com.example.shop", badge: true, done: done) { return }
        done(r.content) // not ours
    }
}
```

To show the notification as a message from the business, with its name and picture (a communication notification), add the **Communication Notifications** capability to the app and `NSUserActivityTypes` = `INSendMessageIntent` to the extension's Info.plist. Without it the notification looks as before.

The extension:
- groups each chat into its own thread (`sph-<box>`);
- counts unread messages once per message, even when a push is delivered twice;
- sets the badge.

### Calls (`SapheronCalls`)

```swift
import SapheronCalls
import SapheronWebRTC
SapheronCalls.enable(engine: SapheronWebRTCEngine()) // after Sapheron.configure
```

- **Capabilities:**
  - Background Modes → **Voice over IP** and **Audio, AirPlay, and Picture in Picture**;
  - Push Notifications;
  - `NSMicrophoneUsageDescription`.
- **Ringing:** a team call rings through CallKit, even when the app is closed. Each VoIP push is reported to CallKit at once, as Apple requires.
- **Calls in the Phone app's Recents:** on by default (`SapheronCallOptions(includesCallsInRecents: false)` turns it off). Pass `NSUserActivity` from `scene(_:continue:)` to `SapheronCalls.handle(userActivity:)`: a tap in Recents opens the chat and calls.
- **Your own PushKit registry** (the app has calls of its own): use `SapheronCallOptions(voipPushes: .host)`, so the kit starts no registry. In the app's `pushRegistry(_:didReceiveIncomingPushWith:for:completion:)`, if `SapheronCalls.isSapheronCallPush(payload.dictionaryPayload)`, call `SapheronCalls.handleVoIPPush(payload.dictionaryPayload, completion: completion)` and return: the kit reports that call to CallKit, so the app must not. Other pushes are the app's. Pass the token from `pushRegistry(_:didUpdate:for:)` to `SapheronCalls.setVoIPToken(_:)`.
- **Where CallKit may not be used** (the China App Store), use `SapheronCallOptions(useCallKit: false)`:
  - the kit's own screen rings while the app is open;
  - team calls cannot ring a closed app.
- **The call engine:**
  - `SapheronWebRTC` (package sapheron-ios-webrtc) is the engine: Sapheron's own libwebrtc build (`WebRTC.xcframework`) and a small adapter. An app that already has WebRTC (flutter_webrtc, for example) leaves that package out, since an app can hold only one `WebRTC`, and implements `CallEngine` on its own WebRTC.
    - Audio starts only when CallKit turns the call's audio on (`useManualAudio`).
    - One microphone track, Opus, unified plan, max-bundle, rtcp-mux, gathering continually.
    - Licences: WebRTC (BSD) and the code it bundles are listed in `THIRD_PARTY_LICENSES.md`, which also ships inside `SapheronWebRTC.xcframework`. Show it with your app's other notices.
  - `CallEngine` and `CallPeer` are a small protocol: make a peer, create an offer, set the answer, mute, a bitrate cap, and received bytes. Any other engine can be plugged in.
  - Everything else is in the kit, matching the website's `chat.js`:
    - the call's steps;
    - the ICE restart on network changes;
    - the quiet-line check;
    - the 30 s give-up;
    - the 40 kbps cap;
    - "answered elsewhere".

#### Apps with calls of their own

An app that has its own CallKit calls shares its one `CXProvider` with the kit. Apple allows one provider per app: with two, iOS 27 sends every Answer and End to the newer one, so the app's calls could not be answered or ended.

- Call `SapheronCalls.useProvider(_:)` first, in `application(_:didFinishLaunchingWithOptions:)`, before calls are turned on (and before plugins register). The kit then reports its calls through that provider; it never makes one and never sets its delegate.
- The provider's configuration is the app's: the kit's `includesCallsInRecents`, icon and ringtone options are not used.
- In the app's `CXProviderDelegate`, hand each action to the kit first; `perform(_:)` returns false for the app's own calls and leaves those actions alone:

```swift
import AVFoundation
import CallKit
import SapheronCalls

final class Calls: NSObject, CXProviderDelegate {
    let provider = CXProvider(configuration: CXProviderConfiguration())

    override init() {
        super.init()
        provider.setDelegate(self, queue: .main)
        SapheronCalls.useProvider(provider) // before SapheronCalls.enable
    }

    func provider(_ provider: CXProvider, perform action: CXAnswerCallAction) {
        if SapheronCalls.perform(action) { return } // the kit's call
        // …answer the app's own call
    }
    func provider(_ provider: CXProvider, perform action: CXEndCallAction) {
        if SapheronCalls.perform(action) { return }
        // …end the app's own call
    }
    // The same for CXStartCallAction, CXSetMutedCallAction and CXSetHeldCallAction.

    func provider(_ provider: CXProvider, didActivate audioSession: AVAudioSession) {
        SapheronCalls.providerDidActivate(audioSession) // acts only for the kit's call
        // …the app's own call's audio
    }
    func provider(_ provider: CXProvider, didDeactivate audioSession: AVAudioSession) {
        SapheronCalls.providerDidDeactivate(audioSession)
        // …
    }
    func providerDidReset(_ provider: CXProvider) {
        SapheronCalls.providerDidReset()
        // …end the app's own calls
    }
}
```

- `SapheronCalls.owns(_:)` tells whether a call's `UUID` is one of the kit's.
- ⚠ Don't also report the kit's calls, or make a second provider for them: use `voipPushes: .host` (above) when the app has its own PushKit registry.

## Privacy

- **Privacy manifest:** each module ships `PrivacyInfo.xcprivacy`. It declares:
  - no tracking;
  - the data the chat keeps for app functionality: messages, name, email, phone, user ID, device ID, audio, photos and videos, and precise location (only when the visitor shares it);
  - `UserDefaults` (CA92.1).
- **Encrypted storage:** the chat's sign-in pass is kept in the Keychain (this device only). Messages are cached in a SQLite file under Application Support with file protection.
- **Location data is removed from photos** before they are sent.


## Licence

The Sapheron App Kit is proprietary software, licensed under the [Sapheron App Kit License Agreement](https://sapheron.com/legal/app-kit-license). See [LICENSE](LICENSE).

WebRTC and the code it includes are under their own licences: [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md).
