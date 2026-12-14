import 'package:flutter/material.dart';

import '../../../Core/Services/MediaService.dart';
import '../../../Core/State/State.dart';
import '../../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../../Utils/Extensions/ContextExtensions.dart';
import '../../../Utils/Extensions/Responsive.dart';
import '../../../Widgets/Components/AppSheet.dart';
import '../../../Widgets/Components/AppSpinner.dart';
import '../../../Widgets/Components/CustomBottomDialog.dart';
import '../../../Widgets/Components/MarkupText.dart';
import '../../../Widgets/Components/ScreenState.dart';
import '../../../Widgets/Components/ScrollConfig.dart';
import 'ForumComposerState.dart';

class ForumComposer extends StatefulWidget {
  final SocialScreenView view;
  final ForumThread? edit;
  final String? threadId;
  final String? parentId;
  final String? parentName;

  const ForumComposer({
    super.key,
    required this.view,
    this.edit,
    this.threadId,
    this.parentId,
    this.parentName,
  });

  @override
  State<ForumComposer> createState() => _ForumComposerState();
}

class _ForumComposerState extends State<ForumComposer>
    with ScreenStateHost<ForumComposer, ForumComposerState> {
  @override
  ForumComposerState buildState() => ForumComposerState(
    view: widget.view,
    edit: widget.edit,
    threadId: widget.threadId,
    parentId: widget.parentId,
    parentName: widget.parentName,
  );

  @override
  Widget build(BuildContext context) => Watch(() => _build(context));

  Widget _build(BuildContext context) {
    final scheme = context.colorScheme;
    final reply = state.reply;
    return AppSheet(
      title: state.heading,
      trailing: IconButton(
        tooltip: state.preview.value ? getString.edit : getString.preview,
        icon: Icon(
          state.preview.value ? Icons.edit_rounded : Icons.visibility_rounded,
        ),
        onPressed: () => state.preview.value = !state.preview.value,
      ),
      child: ScrollConfig(
        context,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            Dimens.pagePad,
            0,
            Dimens.pagePad,
            Dimens.gap,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (state.preview.value)
                Container(
                  constraints: const BoxConstraints(minHeight: 120),
                  padding: EdgeInsets.all(Dimens.gap),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: state.body.text.trim().isEmpty
                      ? Text(
                          getString.nothingToPreview,
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        )
                      : MarkupText(text: state.body.text, collapsible: false),
                )
              else ...[
                if (!reply)
                  TextField(
                    controller: state.title,
                    textInputAction: TextInputAction.next,
                    maxLength: 120,
                    decoration: InputDecoration(
                      hintText: getString.forumTitleHint,
                    ),
                  ),
                if (!reply) ...[
                  SizedBox(height: Dimens.gapSm),
                  Wrap(
                    spacing: Dimens.gapXs,
                    runSpacing: Dimens.gapXs,
                    children: [
                      for (final c in state.choices)
                        FilterChip(
                          label: Text(c.name),
                          selected: state.categories.contains(c.id),
                          showCheckmark: false,
                          onSelected: (_) => state.toggleCategory(c.id),
                        ),
                    ],
                  ),
                  SizedBox(height: Dimens.gapSm),
                ],
                Wrap(
                  spacing: 2,
                  children: [
                    _tool(Icons.format_bold_rounded, () => state.wrap('__')),
                    _tool(Icons.format_italic_rounded, () => state.wrap('_')),
                    _tool(
                      Icons.visibility_off_rounded,
                      () => state.wrap('~!', '!~'),
                    ),
                    _tool(
                      Icons.link_rounded,
                      () => state.wrap('[', '](https://)'),
                    ),
                  ],
                ),
                TextField(
                  controller: state.body,
                  autofocus: reply,
                  minLines: 4,
                  maxLines: 10,
                  keyboardType: TextInputType.multiline,
                  decoration: InputDecoration(
                    hintText: getString.forumBodyHint,
                  ),
                ),
              ],
              SizedBox(height: Dimens.gap),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: FilledButton.icon(
                  onPressed: state.busy.value ? null : state.submit,
                  icon: state.busy.value
                      ? const AppSpinner(size: 16)
                      : const Icon(Icons.send_rounded, size: 18),
                  label: Text(
                    widget.edit == null ? getString.post : getString.save,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tool(IconData icon, VoidCallback onTap) => IconButton(
    visualDensity: VisualDensity.compact,
    icon: Icon(icon, size: 20),
    onPressed: onTap,
  );
}

Future<String?> showForumComposer(
  BuildContext context,
  SocialScreenView view, {
  ForumThread? edit,
  String? threadId,
  String? parentId,
  String? parentName,
}) => showCustomBottomDialog<String>(
  context,
  ForumComposer(
    view: view,
    edit: edit,
    threadId: threadId,
    parentId: parentId,
    parentName: parentName,
  ),
);
