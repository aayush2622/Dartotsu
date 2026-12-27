import 'package:flutter/material.dart';

import '../../../Core/Services/MediaService.dart';
import '../../../Core/Services/Model/Media.dart';
import '../../../Core/State/State.dart';
import '../../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../../Widgets/Components/AppSheet.dart';
import '../../../Widgets/Components/CustomBottomDialog.dart';
import '../../../Widgets/Components/ScrollConfig.dart';
import '../../Detail/Comments/CommentsSection.dart';

void showChapterComments(
  BuildContext context, {
  required MediaService service,
  required Media media,
  required int chapter,
  required String title,
}) => showCustomBottomDialog(
  context,
  AppSheet(
    title: '${getString.comments} · $title',
    heightFactor: 0.8,
    child: _ChapterComments(service: service, media: media, chapter: chapter),
  ),
);

class _ChapterComments extends StatefulWidget {
  final MediaService service;
  final Media media;
  final int chapter;

  const _ChapterComments({
    required this.service,
    required this.media,
    required this.chapter,
  });

  @override
  State<_ChapterComments> createState() => _ChapterCommentsState();
}

class _ChapterCommentsState extends State<_ChapterComments> {
  final _scroll = ScrollController();
  late final _media = widget.media.live;
  late final _chapter = Live<int?>(widget.chapter);

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ScrollConfig(
    context,
    child: CustomScrollView(
      controller: _scroll,
      slivers: [
        CommentsSection(
          service: widget.service,
          media: _media,
          scroll: _scroll,
          episode: _chapter,
        ),
      ],
    ),
  );
}
