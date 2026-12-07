import 'package:flutter/material.dart';
import 'package:flutter_ai_app/core/theme/text_styles.dart';
import 'package:markdown_widget/markdown_widget.dart';

class MessageMarkdown extends StatefulWidget {
  const MessageMarkdown({
    super.key,
    required this.messageId,
    required this.text,
  });

  final String messageId;
  final String text;

  @override
  State<MessageMarkdown> createState() => _MessageMarkdownState();
}

class _MessageMarkdownState extends State<MessageMarkdown>
    with SingleTickerProviderStateMixin {
  static final Set<String> _revealed = <String>{};

  late final AnimationController _controller;
  late int _visibleCharacters;
  late List<String> _characters;

  bool get _shouldAnimate =>
      !_revealed.contains(widget.messageId) && widget.text.length > 24;

  @override
  void initState() {
    super.initState();
    _characters = widget.text.characters.toList(growable: false);
    _visibleCharacters = _characters.length;

    final duration = Duration(
      milliseconds: (widget.text.length * 6).clamp(250, 900),
    );

    _controller =
        AnimationController(vsync: this, duration: duration)
          ..addListener(_onTick)
          ..addStatusListener(_onStatus);

    if (_shouldAnimate) {
      _visibleCharacters = 0;
      _controller.forward();
    } else {
      _revealed.add(widget.messageId);
    }
  }

  @override
  void didUpdateWidget(MessageMarkdown oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.text != widget.text) {
      _characters = widget.text.characters.toList(growable: false);
      if (!_controller.isAnimating) {
        _visibleCharacters = _characters.length;
      }
    }
  }

  void _onTick() {
    final next = (_controller.value * _characters.length).floor();
    if (next != _visibleCharacters) {
      setState(() => _visibleCharacters = next);
    }
  }

  void _onStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      _revealed.add(widget.messageId);
      setState(() => _visibleCharacters = _characters.length);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isRevealing = _controller.isAnimating;

    if (isRevealing) {
      return Text(
        _characters.take(_visibleCharacters).join(),
        style: _baseTextStyle(context),
      );
    }

    return MarkdownBlock(
      data: widget.text,
      selectable: true,
      config: MarkdownConfig.darkConfig,
    );
  }

  TextStyle _baseTextStyle(BuildContext context) {
    return AppTextStyles.chatMessageBody;
  }
}
