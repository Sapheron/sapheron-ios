# Changelog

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
