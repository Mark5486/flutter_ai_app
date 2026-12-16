import '../../../../core/errors/failures.dart';

class AttachmentValidator {
  const AttachmentValidator._();

  static const Set<String> allowedImageMimeTypes = {
    'image/jpeg',
    'image/png',
    'image/webp',
  };

  static const int maxImageSizeBytes = 5 * 1024 * 1024;

  static const int maxImageSizeMb = maxImageSizeBytes ~/ (1024 * 1024);

  static void validateImage({
    required String mimeType,
    required int sizeBytes,
  }) {
    if (!allowedImageMimeTypes.contains(mimeType)) {
      throw const AttachmentValidationException(
        ValidationError.imageUnsupportedFormat,
      );
    }

    if (sizeBytes <= 0) {
      throw const AttachmentValidationException(
        ValidationError.imageUnreadable,
      );
    }

    if (sizeBytes > maxImageSizeBytes) {
      throw const AttachmentValidationException(
        ValidationError.imageTooLarge,
        limit: maxImageSizeMb,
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
  const AttachmentValidationException(this.error, {this.limit});

  final ValidationError error;
  final int? limit;

  @override
  String toString() => 'AttachmentValidationException(${error.name})';
}
