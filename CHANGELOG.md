# Changelog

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
