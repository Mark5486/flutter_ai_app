import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

Future<Uint8List> readRecordingBytes(
  String path, {
  required http.Client httpClient,
}) async {
  try {
    final response = await httpClient.get(Uri.parse(path));
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw StateError(CurrentL10n.strings.audioBrowserReadFailed);
    }
    return response.bodyBytes;
  } finally {
    httpClient.close();
  }
}
