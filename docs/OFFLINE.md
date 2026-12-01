# Offline behaviour

The chat is cache-first, and the cache is the device, not a server.

## What happens when you open a conversation

```
ChatRepositoryImpl.getMessages(chatId)
        │
        ├── 1. read the cached page from SharedPreferences
        │      └── if it exists → yield it immediately (screen renders)
        │
        ├── 2. subscribe to the Firestore stream
        │      └── on each snapshot → write it to the cache → yield it
        │
        └── 3. on a network error
               ├── cache was already shown → stay quiet, the user is reading offline
               └── no cache → yield ServerFailure (the error state)
```

## Why the cache is optional

`ChatRepositoryImpl(remoteDataSource, {localDataSource})` takes the cache as an
optional constructor argument. That keeps the repository testable without a
device, and keeps the previous behaviour intact for any caller that does not want
caching.

## Where it lives

| Piece | File |
| --- | --- |
| Cache contract and implementation | `lib/features/chat/data/datasources/chat_local_data_source.dart` |
| JSON-safe message form | `ChatMessageModel.toCacheMap` / `fromCacheMap` |
| Cache-first read | `lib/features/chat/data/repositories/chat_repository_impl.dart` |
| Storage key | `LocalStorageKeys.cachedMessagesPrefix` + chat id |

## Limits, on purpose

- The newest **60** messages per conversation are kept. Older history stays in
  Firestore; opening the chat online restores it.
- A cache entry that cannot be decoded is deleted rather than surfaced, so a
  format change can never break the app.
- A failed cache write is swallowed: caching must never block sending or reading.
- Only the message page is cached. Attachments and audio stay as URLs, so media
  still needs a connection.

## Tests

`test/features/chat/data/models/chat_message_model_cache_test.dart` covers the
JSON round trip, a message with no optional fields, and a broken payload.
