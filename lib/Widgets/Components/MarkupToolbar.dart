import 'package:flutter/material.dart';

import '../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../Utils/Extensions/ContextExtensions.dart';
import '../../Utils/Extensions/Responsive.dart';
import 'MarkupText.dart';

void wrapSelection(
  TextEditingController controller,
  String before, [
  String? after,
]) {
  final value = controller.value;
  final selection = value.selection;
  final start = selection.isValid ? selection.start : value.text.length;
  final end = selection.isValid ? selection.end : value.text.length;
  final text = value.text;
  final inner = text.substring(start, end);
  final closing = after ?? before;
  controller.value = TextEditingValue(
    text: text.replaceRange(start, end, '$before$inner$closing'),
    selection: TextSelection.collapsed(
      offset: start + before.length + inner.length,
    ),
  );
}

class MarkupToolbar extends StatelessWidget {
  final TextEditingController controller;
  final bool image;

  const MarkupToolbar({
    super.key,
    required this.controller,
    this.image = false,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 2,
      children: [
        _tool(Icons.format_bold_rounded, getString.markupBold, '__'),
        _tool(Icons.format_italic_rounded, getString.markupItalic, '_'),
        _tool(
          Icons.visibility_off_rounded,
          getString.markupSpoiler,
          '~!',
          '!~',
        ),
        _tool(Icons.link_rounded, getString.markupLink, '[', '](https://)'),
        if (image)
          _tool(Icons.image_rounded, getString.markupImage, 'img(', ')'),
      ],
    );
  }

  Widget _tool(IconData icon, String tip, String before, [String? after]) =>
      IconButton(
        tooltip: tip,
        visualDensity: VisualDensity.compact,
        icon: Icon(icon, size: 20),
        onPressed: () => wrapSelection(controller, before, after),
      );
}

class MarkupPreview extends StatelessWidget {
  final String text;

  const MarkupPreview({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      constraints: const BoxConstraints(minHeight: 120),
      padding: EdgeInsets.all(Dimens.gap),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(16),
      ),
      child: text.trim().isEmpty
          ? Text(
              getString.nothingToPreview,
              style: context.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            )
          : MarkupText(text: text, collapsible: false),
    );
  }
}
