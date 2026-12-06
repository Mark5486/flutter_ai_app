import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/constants/app_sizes.dart';
import 'package:flutter_ai_app/features/attachment/presentation/cubit/attachment_cubit.dart';
import 'package:flutter_ai_app/features/attachment/presentation/cubit/attachment_state.dart';
import 'package:flutter_ai_app/features/attachment/presentation/widgets/attachment_preview_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ai_app/core/extensions/l10n_extension.dart';

class AttachmentView extends StatelessWidget {
  const AttachmentView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSizes.paddingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ElevatedButton.icon(
            onPressed: () => context.read<AttachmentCubit>().pickImage(),
            icon: const Icon(Icons.image_outlined),
            label: Text(context.l10n.pickImage),
          ),
          const SizedBox(height: AppSizes.paddingLarge),
          BlocBuilder<AttachmentCubit, AttachmentState>(
            builder: (context, state) {
              if (state is AttachmentPicking) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppSizes.paddingExtraLarge),
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              if (state is AttachmentReady) {
                return AttachmentPreviewBar(
                  attachment: state.attachment,
                  onRemove:
                      () => context.read<AttachmentCubit>().resetAttachment(),
                );
              }

              if (state is AttachmentFailure) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSizes.paddingMedium),
                    child: Column(
                      children: [
                        Text(
                          state.message,
                          style: const TextStyle(color: Colors.red),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSizes.paddingSmall),
                        TextButton.icon(
                          onPressed:
                              () => context.read<AttachmentCubit>().retry(),
                          icon: const Icon(Icons.refresh),
                          label: Text(context.l10n.retry),
                        ),
                      ],
                    ),
                  ),
                );
              }

              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(AppSizes.paddingExtraLarge),
                  child: Text(
                    context.l10n.chooseImagePrompt,
                    style: const TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
