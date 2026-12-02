import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:share_plus/share_plus.dart';

import 'file_delivery_io.dart'
    if (dart.library.js_interop) 'file_delivery_web.dart'
    as platform;

Future<bool> deliverFile({
  required Uint8List bytes,
  required String fileName,
  required String mimeType,
  String? text,
  String? subject,
}) async {
  try {
    if (kIsWeb) {
      return platform.downloadBytes(bytes, fileName, mimeType);
    }
    final path = await platform.writeTempFile(bytes, fileName);
    if (path == null) return false;
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(path, mimeType: mimeType)],
        text: text,
        subject: subject,
      ),
    );
    return true;
  } catch (_) {
    return false;
  }
}
