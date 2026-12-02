import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

import 'file_delivery.dart';

Future<bool> shareMessageAsImage({
  required GlobalKey boundaryKey,
  required String text,
}) async {
  try {
    final boundary =
        boundaryKey.currentContext?.findRenderObject()
            as RenderRepaintBoundary?;

    if (boundary == null) {
      return false;
    }

    final image = await boundary.toImage(pixelRatio: 3);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

    if (byteData == null) {
      return false;
    }

    return await deliverFile(
      bytes: byteData.buffer.asUint8List(),
      fileName: 'reply-${DateTime.now().millisecondsSinceEpoch}.png',
      mimeType: 'image/png',
      text: text,
    );
  } catch (_) {
    return false;
  }
}
