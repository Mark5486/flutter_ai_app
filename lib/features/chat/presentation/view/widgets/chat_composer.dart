part of '../chat_view.dart';

class _ChatComposer extends StatelessWidget {
  const _ChatComposer();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChatCubit, ChatState>(
      listenWhen: (previous, current) {
        final wasSending = previous is ChatSuccess ? previous.isSending : false;
        final isSending = current is ChatSuccess ? current.isSending : false;

        return wasSending && !isSending;
      },
      listener: (context, state) {
        final attachmentCubit = context.read<AttachmentCubit>();
        final isAttachmentUploading =
            attachmentCubit.state is AttachmentUploading;

        final sendError =
            state is ChatSuccess
                ? state.sendError
                : state is ChatError
                ? state.message
                : null;

        if (sendError != null) {
          if (isAttachmentUploading) attachmentCubit.uploadFailed(sendError);
        } else {
          if (isAttachmentUploading) attachmentCubit.resetAttachment();
          context.read<AudioCubit>().resetAudio();
        }
      },
      child: BlocBuilder<ChatCubit, ChatState>(
        buildWhen: (previous, current) {
          final wasSending =
              previous is ChatSuccess ? previous.isSending : false;
          final isSending = current is ChatSuccess ? current.isSending : false;

          return wasSending != isSending;
        },
        builder: (context, state) {
          final isSending = state is ChatSuccess && state.isSending;

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isSending)
                const LinearProgressIndicator(
                  minHeight: 2,
                  color: Color(0xFF9F7BFF),
                  backgroundColor: Color(0xFF1E1840),
                ),
              IgnorePointer(
                ignoring: isSending,
                child: Opacity(
                  opacity: isSending ? 0.6 : 1,
                  child: ChatInputField(
                    onSendMessage: (
                      text,
                      attachment,
                      audio,
                      webSearch,
                      thinking,
                    ) {
                      final message = text.trim();

                      if (message.isEmpty &&
                          attachment == null &&
                          audio == null) {
                        return;
                      }

                      if (attachment != null) {
                        context.read<AttachmentCubit>().startUploading();
                      }

                      context.read<ChatCubit>().sendMessage(
                        message,
                        attachment: attachment,
                        audio: audio,
                        webSearch: webSearch,
                        thinking: thinking,
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
