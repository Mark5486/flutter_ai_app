import 'package:flutter/material.dart';
import 'package:flutter_ai_app/features/chat/presentation/widgets/message_parts/message_markdown.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget wrap(Widget child) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: Scaffold(
        backgroundColor: const Color(0xFF0B0819),
        body: SizedBox(width: 320, child: child),
      ),
    );
  }

  group('MessageMarkdown', () {
    testWidgets('reveal keeps emoji and combining marks intact', (
      tester,
    ) async {
      final text = '👨‍👩‍👧‍👦👍🏽مُرَحَّبًا' * 8;
      await tester.pumpWidget(
        wrap(MessageMarkdown(messageId: 'unicode', text: text)),
      );
      await tester.pump(const Duration(milliseconds: 333));
      final visible = tester.widget<Text>(find.byType(Text).last).data!;
      final clusters = text.characters.toList();
      final prefixes = <String>{''};
      var prefix = '';
      for (final cluster in clusters) {
        prefix += cluster;
        prefixes.add(prefix);
      }
      expect(visible, isNotEmpty);
      expect(visible.length, lessThan(text.length));
      expect(prefixes, contains(visible));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders a markdown reply without overflowing', (tester) async {
      await tester.pumpWidget(
        wrap(
          const MessageMarkdown(
            messageId: 'm1',
            text:
                '## عنوان\n\n- أول نقطة\n- تاني نقطة\n\n```dart\nfinal x = 1;\n```',
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.textContaining('عنوان'), findsOneWidget);
    });

    testWidgets('renders plain text that is not markdown', (tester) async {
      await tester.pumpWidget(
        wrap(const MessageMarkdown(messageId: 'm2', text: 'رد قصير')),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('رد قصير'), findsOneWidget);
    });

    testWidgets('renders an existing message instantly the second time', (
      tester,
    ) async {
      const text = 'رسالة طويلة شوية عشان الأنيميشن يشتغل عليها في أول مرة بس';

      await tester.pumpWidget(
        wrap(const MessageMarkdown(messageId: 'm3', text: text)),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('رسالة طويلة'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(
        wrap(const MessageMarkdown(messageId: 'm3', text: text)),
      );
      await tester.pump();
      expect(find.textContaining('رسالة طويلة'), findsOneWidget);
    });
  });
}
