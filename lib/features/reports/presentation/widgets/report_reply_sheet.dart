import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/constants/app_sizes.dart';
import 'package:flutter_ai_app/core/extensions/l10n_extension.dart';
import 'package:flutter_ai_app/core/theme/text_styles.dart';
import 'package:flutter_ai_app/l10n/gen/app_localizations.dart';

import '../../domain/entities/content_report.dart';
import '../cubit/report_cubit.dart';

Future<void> showReportReplySheet(
  BuildContext context, {
  required ReportCubit cubit,
  required String messageId,
  required String messageText,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: const Color(0xFF151027),
    barrierColor: Colors.black54,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSizes.radius28),
      ),
    ),
    builder:
        (_) => ReportReplySheet(
          cubit: cubit,
          messageId: messageId,
          messageText: messageText,
        ),
  );
}

class ReportReplySheet extends StatefulWidget {
  const ReportReplySheet({
    super.key,
    required this.cubit,
    required this.messageId,
    required this.messageText,
  });

  final ReportCubit cubit;
  final String messageId;
  final String messageText;

  @override
  State<ReportReplySheet> createState() => _ReportReplySheetState();
}

class _ReportReplySheetState extends State<ReportReplySheet> {
  static const int _maxNoteLength = 500;

  final _noteController = TextEditingController();

  ReportReason? _reason;
  bool _sending = false;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final reason = _reason;

    if (reason == null || _sending) {
      return;
    }

    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    setState(() => _sending = true);

    final error = await widget.cubit.submitReport(
      messageId: widget.messageId,
      messageText: widget.messageText,
      reason: reason,
      note: _noteController.text,
    );

    if (!mounted) {
      return;
    }

    if (error != null) {
      setState(() => _sending = false);
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    navigator.pop();
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.reportSent)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.paddingLarge,
            AppSizes.gap20,
            AppSizes.paddingLarge,
            AppSizes.paddingLarge,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.reportSheetTitle,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSizes.gap6),
              Text(
                l10n.reportSheetSubtitle,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.55),
                  fontSize: 12.5,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: AppSizes.paddingMedium),
              for (final reason in ReportReason.values)
                _ReasonTile(
                  label: _reasonLabel(l10n, reason),
                  selected: _reason == reason,
                  onTap:
                      _sending
                          ? null
                          : () => setState(() => _reason = reason),
                ),
              const SizedBox(height: AppSizes.paddingMedium),
              TextField(
                controller: _noteController,
                enabled: !_sending,
                maxLines: 3,
                maxLength: _maxNoteLength,
                style: AppTextStyles.inputText,
                decoration: InputDecoration(
                  labelText: l10n.reportDetailsLabel,
                  hintText: l10n.reportDetailsHint,
                  labelStyle: const TextStyle(color: Colors.white54),
                  hintStyle: const TextStyle(color: Colors.white38),
                  counterStyle: const TextStyle(color: Colors.white38),
                  filled: true,
                  fillColor: const Color(0xFF1E1840),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radius14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.paddingMedium),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF9F7BFF),
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(AppSizes.gap44),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
                    ),
                  ),
                  onPressed: _reason == null || _sending ? null : _submit,
                  child:
                      _sending
                          ? const SizedBox(
                            width: AppSizes.icon20,
                            height: AppSizes.icon20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                          : Text(l10n.reportSend),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReasonTile extends StatelessWidget {
  const _ReasonTile({
    required this.label,
    required this.selected,
    this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFF9F7BFF);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.paddingSmall),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSizes.radius14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.gap14,
            vertical: AppSizes.gap12,
          ),
          decoration: BoxDecoration(
            color:
                selected
                    ? accent.withValues(alpha: 0.16)
                    : Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(AppSizes.radius14),
            border: Border.all(
              color:
                  selected
                      ? accent
                      : Colors.white.withValues(alpha: 0.08),
            ),
          ),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                size: AppSizes.iconSmall,
                color: selected ? accent : Colors.white38,
              ),
              const SizedBox(width: AppSizes.gap10),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _reasonLabel(AppLocalizations l10n, ReportReason reason) {
  return switch (reason) {
    ReportReason.harassment => l10n.reportReasonHarassment,
    ReportReason.hate => l10n.reportReasonHate,
    ReportReason.sexual => l10n.reportReasonSexual,
    ReportReason.violence => l10n.reportReasonViolence,
    ReportReason.selfHarm => l10n.reportReasonSelfHarm,
    ReportReason.other => l10n.reportReasonOther,
  };
}
