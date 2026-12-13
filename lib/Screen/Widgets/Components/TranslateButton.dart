import 'dart:async';

import 'package:flutter/material.dart';

import '../../../Core/Preferences/PrefManager.dart';
import '../../../Core/State/State.dart';
import '../../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../../Utils/Functions/SnackBar.dart';
import '../../Reader/Engine/NovelTranslate.dart';
import '../../Reader/Engine/ReaderSettings.dart';

class TranslateButton extends StatefulWidget {
  final String text;
  final String? translated;
  final ValueChanged<String?> onChanged;

  const TranslateButton({
    super.key,
    required this.text,
    required this.translated,
    required this.onChanged,
  });

  @override
  State<TranslateButton> createState() => _TranslateButtonState();
}

class _TranslateButtonState extends State<TranslateButton> {
  final _loading = false.live;

  Future<void> _toggle() async {
    if (widget.translated != null) return widget.onChanged(null);
    if (_loading.value) return;
    _loading.value = true;
    final custom = ReaderPrefs.global.value.translateTo;
    final to = custom.isNotEmpty ? custom : PrefName.appLocale.value;
    try {
      final result = await translateSynopsis(widget.text, to);
      if (mounted) widget.onChanged(result);
    } catch (e) {
      snackString(getString.novelTranslateFailed(e.toString()));
    } finally {
      _loading.value = false;
    }
  }

  @override
  Widget build(BuildContext context) => Watch(() {
    final active = widget.translated != null;
    if (_loading.value) {
      return const Padding(
        padding: EdgeInsets.all(12),
        child: SizedBox(
          width: 18,
          height: 18,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }
    return IconButton(
      visualDensity: VisualDensity.compact,
      tooltip: active
          ? getString.novelTranslateShowOriginal
          : getString.novelSectionTranslate,
      onPressed: () => unawaited(_toggle()),
      icon: Icon(
        active ? Icons.translate_rounded : Icons.g_translate_rounded,
        color: active ? Theme.of(context).colorScheme.primary : null,
      ),
    );
  });
}
