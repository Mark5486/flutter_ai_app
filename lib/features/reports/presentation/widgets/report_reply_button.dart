import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/constants/app_sizes.dart';
import 'package:flutter_ai_app/core/extensions/l10n_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../chat/domain/entities/chat_message.dart';
import '../cubit/report_cubit.dart';
import 'report_reply_sheet.dart';

class ReportReplyButton extends StatelessWidget {
  const ReportReplyButton({super.key, required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final reported = context.select<ReportCubit, bool>(
      (cubit) => cubit.isReported(message.id),
    );
    final color = reported ? const Color(0xFF9F7BFF) : Colors.white38;

    return InkWell(
      borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
      onTap:
          reported
              ? null
              : () => showReportReplySheet(
                context,
                cubit: context.read<ReportCubit>(),
                messageId: message.id,
                messageText: message.text,
              ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.gap6,
          vertical: AppSizes.paddingExtraSmall,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.flag, size: AppSizes.icon14, color: color),
            const SizedBox(width: AppSizes.paddingExtraSmall),
            Text(
              reported ? context.l10n.reportedAlready : context.l10n.reportReply,
              style: TextStyle(color: color, fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}
