import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

Future<bool> shareMessageAsImage({
  required GlobalKey boundaryKey,
  required String text,
}) async {
  final boundary =
      boundaryKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;

  if (boundary == null) {
    return false;
  }

  final image = await boundary.toImage(pixelRatio: 3);
  final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

  if (byteData == null) {
    return false;
  }

  final directory = await getTemporaryDirectory();
  final file = File(
    '${directory.path}/reply-${DateTime.now().millisecondsSinceEpoch}.png',
  );
  await file.writeAsBytes(byteData.buffer.asUint8List(), flush: true);

  await SharePlus.instance.share(
    ShareParams(files: [XFile(file.path, mimeType: 'image/png')], text: text),
  );

  return true;
}
