import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_ai_app/core/l10n/current_l10n.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:http/http.dart' as http;

class PreparedChatImage {
  const PreparedChatImage({required this.dataUrl, required this.bytes});

  final String dataUrl;
  final Uint8List bytes;
}

class ChatMessageImageService {
  ChatMessageImageService({required http.Client httpClient})
    : _httpClient = httpClient;

  final http.Client _httpClient;

  static const compressedMime = 'image/jpeg';
  static const _maxEncodedImageChars = 900 * 1000;
  static const _hardEncodedImageLimit = 950 * 1000;

  Future<PreparedChatImage> prepare(Uint8List bytes) async {
    var compressed = bytes;

    if (!kIsWeb) {
      try {
        final firstPass = await FlutterImageCompress.compressWithList(
          bytes,
          minWidth: 1024,
          minHeight: 1024,
          quality: 70,
          format: CompressFormat.jpeg,
        );
        compressed = Uint8List.fromList(firstPass);
      } catch (_) {}
    }

    var encoded = base64Encode(compressed);

    if (encoded.length > _maxEncodedImageChars && !kIsWeb) {
      try {
        final secondPass = await FlutterImageCompress.compressWithList(
          bytes,
          minWidth: 800,
          minHeight: 800,
          quality: 60,
          format: CompressFormat.jpeg,
        );
        final smaller = Uint8List.fromList(secondPass);
        final smallerEncoded = base64Encode(smaller);
        if (smallerEncoded.length < encoded.length) {
          compressed = smaller;
          encoded = smallerEncoded;
        }
      } catch (_) {}
    }

    if (encoded.length > _hardEncodedImageLimit) {
      throw Exception(CurrentL10n.strings.imageTooLargeAfterCompress);
    }

    return PreparedChatImage(
      dataUrl: 'data:$compressedMime;base64,$encoded',
      bytes: compressed,
    );
  }

  Future<Uint8List> loadBytes(String url) async {
    if (url.startsWith('data:')) {
      return base64Decode(url.substring(url.indexOf(',') + 1));
    }

    final response = await _httpClient
        .get(Uri.parse(url))
        .timeout(const Duration(seconds: 20));

    if (response.statusCode != 200) {
      throw Exception(CurrentL10n.strings.imageReloadFailed);
    }

    return response.bodyBytes;
  }
}
