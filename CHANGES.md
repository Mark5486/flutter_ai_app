# Changes in this build

Everything from the previous build (strict lints, full localization, settings,
offline cache, CI, README) **plus** the three additions below.

## What is new

### 1. Markdown replies with syntax-highlighted code

`MessageMarkdown` renders every assistant reply through `markdown_widget`:
headings, bold, lists, tables, blockquotes and fenced code blocks with syntax
highlighting, instead of the raw `##`, `-` and backticks.

- File: `lib/features/chat/presentation/widgets/message_parts/message_markdown.dart`
- Wired into `message_bubble.dart`: user messages stay plain text, assistant
  messages go through the renderer.
- Uses `MarkdownBlock` (a Column) rather than the scrollable `MarkdownWidget`, so
  it sizes itself inside a bubble.
- Selectable, so a user can copy a code block.

### 2. Replies revealed progressively

The first time a message appears it is typed out over 250–900 ms depending on
length; after that it renders instantly. A static set keyed by message id means
scrolling never replays the animation.

While the text is still being revealed it is drawn as plain text, then swapped
for the formatted Markdown at the end. That avoids half-written code fences
rendering as broken Markdown mid-animation.

### 3. Search inside a conversation

A search button in the chat header opens `ChatSearchPage`, which reads the
conversation through the same `GetMessagesUseCase` the chat uses, so search also
works offline against the cached page. Results show the sender and a three-line
preview.

## Still not in this build

These three need a device or a backend change, and I could not verify them here:

- **True token streaming** — the reply arriving in pieces from the server. Needs
  the Cloudflare chat Worker to switch to `streamGenerateContent` and emit SSE,
  plus SSE parsing in `chat_remote_data_source.dart`. The progressive reveal
  above gives the same feel today without touching the backend.
- **Biometric app lock** — `local_auth` plus changing `MainActivity` to
  `FlutterFragmentActivity` and adding `USE_BIOMETRIC`.
- **Local notifications** — `flutter_local_notifications` needs Android
  desugaring enabled in Gradle and manifest receivers.

## Result

```
dart format --set-exit-if-changed .   → clean
flutter analyze --no-fatal-infos      → 0 errors (info: material.dart deprecation)
flutter test                          → 78/78 passing
```
