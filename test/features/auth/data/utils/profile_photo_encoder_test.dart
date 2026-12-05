import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_ai_app/features/auth/data/utils/profile_photo_encoder.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

Uint8List _noisyPng(int width, int height) {
  final image = img.Image(width: width, height: height);
  for (var y = 0; y < height; y++) {
    for (var x = 0; x < width; x++) {
      image.setPixelRgb(
        x,
        y,
        (x * 7 + y * 13) % 256,
        (x * 31 + y * 3) % 256,
        (x * 5 + y * 29) % 256,
      );
    }
  }
  return Uint8List.fromList(img.encodePng(image));
}

void main() {
  test('downscales a large photo to the avatar edge and a safe payload', () {
    final encoded = encodeProfilePhotoBase64(_noisyPng(1200, 900));

    expect(encoded, isNotNull);
    expect(encoded!.length, lessThanOrEqualTo(kProfilePhotoMaxBase64Chars));

    final decoded = img.decodeJpg(base64Decode(encoded))!;
    expect(decoded.width, kProfilePhotoMaxEdge);
    expect(decoded.height, lessThanOrEqualTo(kProfilePhotoMaxEdge));
  });

  test('keeps a photo that is already small at its own size', () {
    final encoded = encodeProfilePhotoBase64(_noisyPng(64, 48));

    expect(encoded, isNotNull);
    final decoded = img.decodeJpg(base64Decode(encoded!))!;
    expect(decoded.width, 64);
    expect(decoded.height, 48);
  });

  test('shrinks further instead of failing when the cap is tight', () {
    final encoded = encodeProfilePhotoBase64(
      _noisyPng(512, 512),
      maxBase64Chars: 6000,
    );

    expect(encoded, isNotNull);
    expect(encoded!.length, lessThanOrEqualTo(6000));

    final decoded = img.decodeJpg(base64Decode(encoded))!;
    expect(decoded.width, lessThanOrEqualTo(kProfilePhotoMaxEdge));
  });

  test('returns null when the bytes are not an image', () {
    final notAnImage = Uint8List.fromList(List<int>.filled(128, 9));

    expect(encodeProfilePhotoBase64(notAnImage), isNull);
  });
}
