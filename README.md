# Flutter AI Assistant

An AI chat app, built with Flutter and Firebase.

I built this because I didn't want to build another copy of something that already exists.

## What it does

- Chat with an AI assistant through a Cloudflare Worker (the Worker holds the model key, not the app)
- Real-time chat history in Firestore, with image attachments compressed and sent with the message
- Voice messages: record, and get speech transcribed through the Worker

## Architecture

Clean Architecture, one feature per folder: chat, auth, audio and attachment each split into presentation, domain and data. The domain layer holds the business logic; the data layer maps Firestore documents into plain Dart objects, so nothing above the data layer knows Firebase exists. Errors travel as values, not exceptions: everything returns Either<Failure, T> (dartz), and a single NetworkBoundResource mixin owns the offline decision with four explicit cache policies (cache-first, network-first, network-only, cache-only) instead of scattered try/catch. Chat keeps screen state and one-shot actions separate: one class drives what's on screen, another handles actions like edit and retry. DI is get_it, one module per feature, so each feature registers itself. Platform differences use Dart conditional imports: the audio file reader has separate IO and web implementations picked at compile time.

## Testing and CI

Tests cover the core parts and the app's features. GitHub Actions analyzes the app and runs the tests on every push and pull request to main, and a separate workflow deploys the Cloudflare Workers on demand.

## Stack

- get_it for DI
- dartz (Either for error handling)
- Firebase: Auth (email + Google sign-in), Firestore
- Cloudflare Workers (chat backend + speech transcription), called over http
- record + audioplayers for voice messages
- flutter_image_compress for image attachments
- url_launcher
- mocktail (12 test files)
