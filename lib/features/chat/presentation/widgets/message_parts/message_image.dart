import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/constants/app_sizes.dart';

class MessageImage extends StatefulWidget {
  const MessageImage({super.key, required this.imageUrl});

  final String imageUrl;

  @override
  State<MessageImage> createState() => _MessageImageState();
}

class _MessageImageState extends State<MessageImage> {
  Uint8List? _dataUrlBytes;

  @override
  void initState() {
    super.initState();
    _dataUrlBytes = _decodeDataUrl(widget.imageUrl);
  }

  @override
  void didUpdateWidget(covariant MessageImage oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.imageUrl != widget.imageUrl) {
      _dataUrlBytes = _decodeDataUrl(widget.imageUrl);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      child: _image(),
    );
  }

  Widget _image() {
    final bytes = _dataUrlBytes;

    if (bytes != null) {
      return Image.memory(
        bytes,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _brokenImage(),
      );
    }

    if (widget.imageUrl.startsWith('data:')) {
      return _brokenImage();
    }

    return Image.network(
      widget.imageUrl,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;

        return const SizedBox(
          height: 180,
          width: 240,
          child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
        );
      },
      errorBuilder: (context, error, stackTrace) => _brokenImage(),
    );
  }

  static Uint8List? _decodeDataUrl(String imageUrl) {
    if (!imageUrl.startsWith('data:')) return null;

    try {
      return base64Decode(imageUrl.substring(imageUrl.indexOf(',') + 1));
    } catch (_) {
      return null;
    }
  }

  Widget _brokenImage() {
    return const SizedBox(
      height: AppSizes.mediaPreviewHeight,
      width: 200,
      child: Center(
        child: Icon(Icons.broken_image_outlined, color: Colors.white70),
      ),
    );
  }
}
