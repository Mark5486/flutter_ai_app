import 'dart:ui';

import 'package:flutter_ai_app/core/errors/failures.dart';
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';
import 'package:flutter_ai_app/core/l10n/failure_localizer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  tearDown(() => CurrentL10n.update(const Locale('ar')));

  test('default failure messages follow the selected locale', () {
    const failure = ServerFailure();
    CurrentL10n.update(const Locale('en'));
    expect(failure.message, 'Something went wrong on the server');
    CurrentL10n.update(const Locale('ar'));
    expect(failure.message, 'حدث خطأ في الخادم');
  });

  test('custom failure messages are preserved', () {
    CurrentL10n.update(const Locale('en'));
    expect(const ServerFailure('custom').message, 'custom');
  });

  test('unsupported locales do not replace the current locale', () {
    CurrentL10n.update(const Locale('en'));
    CurrentL10n.update(const Locale('fr'));
    expect(CurrentL10n.locale.languageCode, 'en');
  });
}
