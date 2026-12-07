import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/constants/app_sizes.dart';
import 'package:flutter_ai_app/core/theme/text_styles.dart';
import 'package:flutter_ai_app/features/attachment/domain/entity/attachment_entity.dart';

class AttachmentPreviewBar extends StatelessWidget {
  final AttachmentEntity attachment;
  final VoidCallback onRemove;

  const AttachmentPreviewBar({
    super.key,
    required this.attachment,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSizes.gap12,
        vertical: AppSizes.gap6,
      ),
      padding: const EdgeInsets.all(AppSizes.paddingSmall),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          if (attachment.type == AttachmentType.image)
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
              child: Image.memory(
                attachment.bytes,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
            )
          else
            Container(
              width: 50,
              height: 50,
              decoration: const BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.all(
                  Radius.circular(AppSizes.radiusSmall),
                ),
              ),
              child: const Icon(Icons.picture_as_pdf, color: Colors.white),
            ),
          const SizedBox(width: AppSizes.gap12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  attachment.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.listTitleBold,
                ),
                Text(
                  attachment.mimeType,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close_rounded, color: Colors.red),
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }
}
