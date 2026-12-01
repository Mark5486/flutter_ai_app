# Localization

The app ships in Arabic and English. All user-facing text lives in ARB files and
is generated into a typed `AppLocalizations` class; no widget holds a hard-coded
sentence.

## How it is wired

| Piece | Where |
| --- | --- |
| Translation sources | `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb` |
| Generation config | `l10n.yaml` |
| Generated code | `lib/l10n/gen/` (excluded from analysis) |
| Convenience getter | `lib/core/extensions/l10n_extension.dart` → `context.l10n` |
| Locale wiring | `lib/main.dart` (`localizationsDelegates`, `supportedLocales`) |

```dart
Text(context.l10n.newChat)
```

## Adding a string

1. Add the key to `app_en.arb` (the template) **and** `app_ar.arb`.
2. Run `flutter gen-l10n`.
3. Use `context.l10n.yourKey`.

`flutter pub get` also runs generation, because `generate: true` is set in
`pubspec.yaml`.

## Rules this project follows

- Keys are `lowerCamelCase` and describe meaning, not position (`newChat`, not
  `text12`).
- Arabic is the primary language; English is a complete translation, not a
  fallback with gaps.
- Validators take `AppLocalizations` as an argument, so the same rule produces
  the right language for the current locale:
  `Validators.email(value, context.l10n)`.
- Text direction is handled by Flutter: an `ar` locale flips the whole tree to
  RTL, so layouts use `start`/`end` rather than `left`/`right`.
- Placeholders are typed in the ARB file (`loadOlderFailed(error)`), which keeps
  the generated method signature checked at compile time.

## Verifying

```bash
flutter gen-l10n
flutter analyze
flutter test
```

Running the app on an English device shows English; on an Arabic device it
shows Arabic in RTL. Nothing needs to be toggled to get the right result.
