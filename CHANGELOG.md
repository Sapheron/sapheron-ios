# Changelog

## 2.0.2 (2026-12-24)

New: a message that brings one of Sapheron's own tutorial films shows it as
a card: the film's picture with a play mark and its length, the title under
it. A tap opens the video. The bare link line is not shown as well. Every
other link and message is drawn as before. No change in your code; the
words "Watch the video" (VoiceOver) can be set as `watchVideo`.

## 2.0.1 (2026-12-16)

Fixed: in an app with CallKit calls of its own, Answer only opened the app
and the ring never stopped (iPhone, iOS 27). The app and the kit each had a
`CXProvider`; Apple allows one per app, and iOS 27 sends every Answer and
End to the newer one, even for the other provider's calls. The kit's
provider took the app's actions.

New, for an app with calls of its own:
- `SapheronCalls.useProvider(_:)`: the app's one provider, shared with the
  kit. Call it at launch, before calls are on; the kit then reports its
  calls through it, never makes a provider and never sets its delegate.
- `SapheronCalls.perform(_:)`: from the app's `CXProviderDelegate`, first
  thing in each perform; true when the action was for one of the kit's calls.
- `SapheronCalls.providerDidActivate(_:)`, `providerDidDeactivate(_:)` and
  `providerDidReset()`: the app's audio and reset callbacks, handed on.
- `SapheronCalls.owns(_:)`: is this CallKit call one of the kit's?

Also:
- The kit's own provider now fails, never fulfils, an action for a call it
  didn't report or start.
- A call push the kit can't take (calls off) uses the app's shared provider
  when it has one.
- A call push for a call already ringing (the chat's stream brought it
  first) no longer shows a second incoming call.

Fixed in the chat: a short message of the visitor's (a "Hi") could show its
time on a line of its own and cover the top of the next message, now and
then. The list sets its rows on the screen's pixels, so a bubble's box can
come a third of a point narrower than it was measured, and its words broke
their lines again there. Words now break their lines at the box's whole
points (+ half a point) when measured and when drawn, and a bubble's widest
is whole points too, so a bubble lays out the same wherever it lands.

## 2.0.0 (2026-12-14)

**Breaking:** the call engine moved to its own package.
- `SapheronWebRTC` (Sapheron's own WebRTC build and `SapheronWebRTCEngine`)
  is now the package github.com/Sapheron/sapheron-ios-webrtc, same version.
  Apps that use it add that package and change the product's package from
  `sapheron-ios` to `sapheron-ios-webrtc`; the code (`import SapheronWebRTC`)
  stays the same.
- Why: an app that already has WebRTC (flutter_webrtc, for example) could not
  add sapheron-ios at all ("multiple packages declare targets with a
  conflicting name: 'WebRTC'"). It now adds sapheron-ios alone and passes its
  own `CallEngine`.

New:
- `SapheronCallOptions(voipPushes: .host)` for an app with its own PushKit
  registry and calls of its own: the kit starts no registry; the app hands
  Sapheron's call pushes to `SapheronCalls.handleVoIPPush` (check with
  `isSapheronCallPush`) and must not report those to CallKit itself.
- `handleVoIPPush` always reports the push to CallKit, also before calls are
  on (the call then ends at once), so iOS keeps sending VoIP pushes.
- A VoIP token passed to `setVoIPToken` before the chat is set up is kept and
  sent once it is.
- `SapheronCalls.defaultEngine`: the engine the Flutter and React Native
  wrappers use when the app sets none.
- `SapheronCalls.willHandleVoIPPush`: lets the wrappers turn calls on at
  once when the app hands over a push that started it.
- A ringing call no longer changes the phone's audio session; it is set up
  on Answer. With call waiting, a Sapheron call ringing during another call
  (the app's own, for example) leaves that call's sound alone.
- A call answered from CallKit with the app closed or in the background
  now opens on the kit's call page as soon as the app comes to the front.
  Before, the page was never shown (no screen to present on yet) while the
  call carried on. Back in the app during a call, the page shows again,
  unless the person made it the bar at the top.
- Calling back from the Phone app's Recents works:
  - Sapheron calls now carry the kit's own CallKit handle
    (`sapheron:<box>`, the box's name shown), so a tap is known.
  - `SapheronCalls.isSapheronCallActivity(_:)` is new, for apps with
    calls of their own.
  - `handle(userActivity:)` now also takes `INStartAudioCallIntent`.
  - A tap that cold-starts the app is kept until calls are on and the app
    is in front.
  - It calls when the box allows calls, and otherwise opens the chat.
  - Calls from before 2.0.0 still match by the box's name.
- Log lines when a call push is not taken (and why) or the call engine
  fails.
- `Hosts/FlutterWebRTC/SapheronHostWebRTCEngine.swift` (in the kit's source,
  for apps to copy): a `CallEngine` on the app's own WebRTC (flutter_webrtc)
  that changes no app-wide WebRTC setting and leaves the audio switch to the
  app, so its own calls and Sapheron's can follow each other ("End & Accept").

## 1.0.4 (2026-12-12)

- A call shows in the chat as a call card, as in the Inbox: a round phone,
  "Voice call", then "Missed" / "No answer" / "Declined" / "Didn't connect"
  or its length, on the side of whoever called (red when it didn't connect;
  the bubble's own colour on the visitor's side). Before, a call's line was
  a grey note. A call's line no longer changes the agent name in the header.

## 1.0.3 (2026-12-12)

- Links on the visitor's own bubbles are drawn in the bubble's text colour
  (white on a dark accent), underlined; 1.0.2 could still show them in the
  system's link colour, which vanished on the accent.
- The second tick shows the moment the team gets or reads a message: the
  send's own answer ("sent") could arrive after the live "delivered"/"read"
  and put the bubble back to one tick until the next history load. Ticks
  never go back now.
- The unread count changes as soon as the team replies, with the chat
  closed too: the live connection is kept while the app is in front (as
  the web chat), dropped in the background, and back at once on return.

## 1.0.2 (2026-12-12)

- Fixes a crash on iPhone when the chat first opens: in 1.0.0 and 1.0.1
  the frameworks' resource bundles were packaged as links, so the kit
  found no icons, fonts or sounds. Update from 1.0.0 or 1.0.1.
- A signed-in user's own chat (from the website or another phone) opens
  when the chat starts, with its history, instead of after their first
  message.
- Words and icons in a box's own accent colour (chatbot buttons, a list
  message's button, the + menu's icons) read at 4.5:1 or more on the chat:
  lightened in dark mode, darkened for a pale accent in light mode.
- Links in messages: on the visitor's own bubbles, in the bubble's text
  colour (white on a dark accent); on the business's, in the accent,
  darkened (light theme) or lightened (dark theme) to read 4.5:1.
- A tap on a reply's quote glides to the quoted message, centres it and
  outlines it (straight there with Reduce Motion), instead of jumping.

## 1.0.1 (2026-12-12)

- `Sapheron.updateUser` takes `tags`, `labels` and `tagsHash`: a set your
  server signed for the signed-in user, sent to Sapheron exactly as given
  (1.0.0 had no way to send them, so only the signed user id arrived).
- When Sapheron answers that a label isn't in the workspace yet, the same
  details are sent again on the next start instead of being kept as sent.

## 1.0.0 (2026-12)

First release of the Sapheron App Kit for iOS.

- **SapheronChat:** the chat box drawn natively in your app, with the same box key and chat as on your website.
  - Messages, photos, videos, documents, voice notes, locations, contacts, buttons, lists and forms.
  - The chatbot, AI agent and team, with typing, ticks and replies.
  - Signed-in users (JWT), push notifications with Reply and Mark as read, unread count and events.
  - Your own colours, fonts, corners, language and words; right-to-left languages.
- **SapheronCalls:** voice calls with the business, through CallKit or the kit's own call screen.
- **SapheronWebRTC:** the call engine, built on Sapheron's own audio-only WebRTC build.
- **SapheronNotificationService:** badge, grouping and the business as sender, for a Notification Service Extension.
- iOS 16 or later. Prebuilt xcframeworks for iPhone and iPad, and the Simulator (Apple silicon and Intel).
