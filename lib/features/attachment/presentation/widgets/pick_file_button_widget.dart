import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/constants/app_sizes.dart';
import 'package:flutter_ai_app/features/attachment/domain/entity/attachment_entity.dart';
import 'package:flutter_ai_app/core/extensions/l10n_extension.dart';

class PickFileButtonWidget extends StatelessWidget {
  final AttachmentType type;
  final VoidCallback onPressed;

  const PickFileButtonWidget({
    super.key,
    required this.type,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isImage = type == AttachmentType.image;
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(isImage ? Icons.image : Icons.insert_drive_file),
      label: Text(isImage ? context.l10n.pickImage : context.l10n.pickDocument),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.gap20,
          vertical: AppSizes.gap12,
        ),
      ),
    );
  }
}
