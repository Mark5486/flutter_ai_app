import 'package:flutter_ai_app/core/l10n/current_l10n.dart';

class AttachmentValidator {
  const AttachmentValidator._();

  static const Set<String> allowedImageMimeTypes = {
    'image/jpeg',
    'image/png',
    'image/webp',
  };

  static const int maxImageSizeBytes = 5 * 1024 * 1024;

  static void validateImage({
    required String mimeType,
    required int sizeBytes,
  }) {
    if (!allowedImageMimeTypes.contains(mimeType)) {
      throw AttachmentValidationException(
        CurrentL10n.strings.imageUnsupportedFormat,
      );
    }

    if (sizeBytes <= 0) {
      throw AttachmentValidationException(CurrentL10n.strings.imageReadFailed);
    }

    if (sizeBytes > maxImageSizeBytes) {
      throw AttachmentValidationException(
        CurrentL10n.strings.imageTooLarge(maxImageSizeBytes ~/ (1024 * 1024)),
      );
    }
  }

  static String mimeFromExtension(String extension) {
    switch (extension.toLowerCase()) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'webp':
        return 'image/webp';
      default:
        return 'application/octet-stream';
    }
  }
}

class AttachmentValidationException implements Exception {
  const AttachmentValidationException(this.message);

  final String message;

  @override
  String toString() => message;
}
