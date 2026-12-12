import 'package:flutter/material.dart';

import '../../../Core/Services/MediaService.dart';
import '../../../Core/State/State.dart';
import '../../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../../Utils/Functions/SnackBar.dart';
import '../../../Widgets/Components/ScreenState.dart';

class ForumComposerState extends ScreenState {
  final SocialScreenView view;
  final ForumThread? edit;
  final String? threadId;
  final String? parentId;
  final String? parentName;

  ForumComposerState({
    required this.view,
    this.edit,
    this.threadId,
    this.parentId,
    this.parentName,
  });

  bool get reply => threadId != null;

  late final title = TextEditingController(text: edit?.title ?? '');
  late final body = TextEditingController(text: edit?.body ?? '');
  late final categories = <int>[
    for (final c in edit?.categories ?? const <ForumCategory>[])
      if (c.id != forumAnnouncementsCategoryId) c.id,
  ].liveList;
  final busy = false.live;
  final preview = false.live;

  List<ForumCategory> get choices => [
    for (final c in view.forumCategories)
      if (c.id != forumAnnouncementsCategoryId) c,
  ];

  String get heading {
    if (reply) {
      final name = parentName;
      return name == null ? getString.reply : getString.forumReplyTo(name);
    }
    return edit == null ? getString.forumCreate : getString.edit;
  }

  @override
  void onClose() {
    title.dispose();
    body.dispose();
  }

  void toggleCategory(int id) {
    if (categories.contains(id)) {
      categories.remove(id);
    } else {
      categories.add(id);
    }
  }

  void wrap(String before, [String? after]) {
    final value = body.value;
    final selection = value.selection;
    final start = selection.isValid ? selection.start : value.text.length;
    final end = selection.isValid ? selection.end : value.text.length;
    final text = value.text;
    final inner = text.substring(start, end);
    final closing = after ?? before;
    body.value = TextEditingValue(
      text: text.replaceRange(start, end, '$before$inner$closing'),
      selection: TextSelection.collapsed(
        offset: start + before.length + inner.length,
      ),
    );
  }

  Future<void> submit() async {
    if (busy.value) return;
    final text = body.text.trim();
    if (!reply) {
      final heading = title.text.trim();
      if (heading.length < 6) {
        snackString(getString.forumTitleShort);
        return;
      }
      if (heading.length > 120 || text.length > 30000) {
        snackString(getString.forumTooLong);
        return;
      }
      if (text.isEmpty) {
        snackString(getString.forumBodyEmpty);
        return;
      }
      if (categories.isEmpty) {
        snackString(getString.forumPickCategory);
        return;
      }
    } else if (text.isEmpty || text.length > 12000) {
      snackString(
        text.isEmpty ? getString.forumBodyEmpty : getString.forumTooLong,
      );
      return;
    }
    if (!view.canInteract) {
      snackString(getString.forumSignIn);
      return;
    }
    busy.value = true;
    final id = reply
        ? await view.saveForumComment(
            threadId: threadId!,
            parentId: parentId,
            text: text,
          )
        : await view.saveForumThread(
            id: edit?.id,
            title: title.text.trim(),
            body: text,
            categories: categories.toList(),
          );
    if (!mounted) return;
    if (id == null) {
      busy.value = false;
      snackString(getString.couldNotPost);
      return;
    }
    snackString(edit == null ? getString.posted : getString.saved);
    pop(id);
  }
}
