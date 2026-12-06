# flutter_ai_app - changed files

Design tokens, core/widgets, part-file split, dead file removed. Behaviour-preserving: values never changed, only names. No CI, l10n/gen or dependency changes.

## Files in this zip

MODIFIED  lib/core/constants/app_sizes.dart
MODIFIED  lib/core/theme/app_theme.dart
MOVED FROM lib/features/auth/presentation/screen/widgets/custom_primary_button.dart  lib/core/widgets/custom_primary_button.dart
MOVED FROM lib/features/auth/presentation/screen/widgets/custom_social_button.dart  lib/core/widgets/custom_social_button.dart
MOVED FROM lib/features/auth/presentation/screen/widgets/custom_text_field.dart  lib/core/widgets/custom_text_field.dart
MODIFIED  lib/features/attachment/presentation/screen/views/attachment_view.dart
MODIFIED  lib/features/attachment/presentation/widgets/attachment_preview_widget.dart
MODIFIED  lib/features/attachment/presentation/widgets/chat_input_field.dart
MODIFIED  lib/features/attachment/presentation/widgets/pick_file_button_widget.dart
MODIFIED  lib/features/auth/presentation/screen/views/home_view.dart
MODIFIED  lib/features/auth/presentation/screen/views/login_view.dart
MODIFIED  lib/features/auth/presentation/screen/views/register_view.dart
MODIFIED  lib/features/auth/presentation/screen/widgets/auth_header.dart
MODIFIED  lib/features/auth/presentation/screen/widgets/login_form.dart
MODIFIED  lib/features/auth/presentation/screen/widgets/register_form.dart
MODIFIED  lib/features/chat/presentation/pages/chat_search_page.dart
MODIFIED  lib/features/chat/presentation/view/chat_view.dart
MODIFIED  lib/features/chat/presentation/widgets/message_bubble.dart
MODIFIED  lib/features/chat/presentation/widgets/message_parts/message_audio_player.dart
MODIFIED  lib/features/chat/presentation/widgets/message_parts/message_image.dart
MODIFIED  lib/features/chat/presentation/widgets/message_parts/message_sources.dart
MODIFIED  lib/features/chat/presentation/widgets/message_parts/message_status_row.dart
MODIFIED  lib/features/chat/presentation/widgets/message_parts/message_thoughts.dart
MODIFIED  lib/features/chat/presentation/widgets/profile_menu_sheet.dart
MODIFIED  lib/features/settings/presentation/pages/settings_page.dart
MODIFIED  lib/main.dart
NEW       lib/core/services/bloc_observer.dart
NEW       lib/core/widgets/loading_view.dart
NEW       lib/features/chat/presentation/view/widgets/chat_composer.dart
NEW       lib/features/chat/presentation/view/widgets/chat_header.dart
NEW       lib/features/chat/presentation/view/widgets/chat_messages_list.dart
NEW       lib/features/chat/presentation/view/widgets/chat_profile_avatar_button.dart
NEW       lib/features/chat/presentation/view/widgets/chat_sessions_drawer.dart

## DELETE THESE FROM YOUR TREE (moved or removed - a zip cannot delete)

  lib/features/auth/presentation/screen/widgets/custom_primary_button.dart
  lib/features/auth/presentation/screen/widgets/custom_social_button.dart
  lib/features/auth/presentation/screen/widgets/custom_text_field.dart
  lib/features/auth/presentation/screen/widgets/auth_text_field.dart

Files in zip: 33   Deletions: 4
