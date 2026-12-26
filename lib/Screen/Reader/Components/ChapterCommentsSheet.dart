import 'package:flutter/material.dart';

import '../../../Core/Services/MediaService.dart';
import '../../../Core/Services/Model/Media.dart';
import '../../../Core/State/State.dart';
import '../../../Widgets/Components/AppSheet.dart';
import '../../../Widgets/Components/CustomBottomDialog.dart';
import '../../Detail/Comments/CommentsSection.dart';

/// Opens the existing media comment section filtered to the active chapter,
/// mirroring the per-episode comment view in the anime player.
void showChapterCommentsSheet(
  BuildContext context, {
  required MediaService service,
  required Media media,
  required int chapterNumber,
  required String chapterTitle,
}) {
  showCustomBottomDialog(
    context,
    AppSheet(
      title: 'Comments · $chapterTitle',
      child: _ChapterCommentsBody(
        service: service,
        media: media,
        chapterNumber: chapterNumber,
      ),
    ),
  );
}

class _ChapterCommentsBody extends StatefulWidget {
  final MediaService service;
  final Media media;
  final int chapterNumber;

  const _ChapterCommentsBody({
    required this.service,
    required this.media,
    required this.chapterNumber,
  });

  @override
  State<_ChapterCommentsBody> createState() => _ChapterCommentsBodyState();
}

class _ChapterCommentsBodyState extends State<_ChapterCommentsBody> {
  final _scroll = ScrollController();
  late final _media = widget.media.live;
  late final _episode = Live<int?>(widget.chapterNumber);

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.68,
      child: CustomScrollView(
        controller: _scroll,
        slivers: [
          CommentsSection(
            service: widget.service,
            media: _media,
            scroll: _scroll,
            episode: _episode,
          ),
        ],
      ),
    );
  }
}
