import 'dart:io';
import 'dart:typed_data';

import 'package:path_provider/path_provider.dart';

bool downloadBytes(Uint8List bytes, String fileName, String mimeType) => false;

Future<String?> writeTempFile(Uint8List bytes, String fileName) async {
  final directory = await getTemporaryDirectory();
  final file = File('${directory.path}/$fileName');
  await file.writeAsBytes(bytes, flush: true);
  return file.path;
}
