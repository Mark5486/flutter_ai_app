import 'dart:convert';
import 'dart:typed_data';

import 'package:image/image.dart' as img;

const int kProfilePhotoMaxEdge = 256;

const int kProfilePhotoMaxBase64Chars = 180 * 1024;

String? encodeProfilePhotoBase64(
  Uint8List bytes, {
  int maxEdge = kProfilePhotoMaxEdge,
  int maxBase64Chars = kProfilePhotoMaxBase64Chars,
}) {
  final decoded = img.decodeImage(bytes);
  if (decoded == null) return null;

  final upright = img.bakeOrientation(decoded);
  final edges = <int>[
    maxEdge,
    maxEdge * 3 ~/ 4,
    maxEdge * 5 ~/ 8,
    maxEdge ~/ 2,
    maxEdge * 3 ~/ 8,
    maxEdge ~/ 4,
  ];

  for (final edge in edges) {
    final resized = _fitWithin(upright, edge);
    for (final quality in const [80, 65, 50]) {
      final encoded = base64Encode(img.encodeJpg(resized, quality: quality));
      if (encoded.length <= maxBase64Chars) return encoded;
    }
  }

  return null;
}

img.Image _fitWithin(img.Image image, int maxEdge) {
  final longestEdge = image.width >= image.height ? image.width : image.height;
  if (longestEdge <= maxEdge) return image;

  return image.width >= image.height
      ? img.copyResize(
        image,
        width: maxEdge,
        interpolation: img.Interpolation.average,
      )
      : img.copyResize(
        image,
        height: maxEdge,
        interpolation: img.Interpolation.average,
      );
}
