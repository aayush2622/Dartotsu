import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;

import '../../Core/State/State.dart';
import '../../Utils/Extensions/Responsive.dart';
import '../../Utils/Functions/NavigateToScreen.dart';
import '../../Utils/Functions/SnackBar.dart';
import '../../Widgets/Components/AppSheet.dart';
import '../../Widgets/Components/CustomBottomDialog.dart';

/// Aniyomi / Mihon-compatible `details.json` metadata editor for local source
/// folders (inspired by Secozzi/AniyomiLocalManager).
Future<void> showLocalMetadataSheet(
  BuildContext context, {
  required Directory folder,
}) async {
  final file = File(p.join(folder.path, 'details.json'));
  Map<String, dynamic> existing = {};
  if (await file.exists()) {
    try {
      final decoded = jsonDecode(await file.readAsString());
      if (decoded is Map<String, dynamic>) existing = decoded;
    } catch (_) {}
  }
  if (!context.mounted) return;
  await showCustomBottomDialog<void>(
    context,
    AppSheet(
      title: 'Local Metadata',
      child: _LocalMetadataBody(file: file, initial: existing),
    ),
  );
}

class _LocalMetadataBody extends StatefulWidget {
  final File file;
  final Map<String, dynamic> initial;

  const _LocalMetadataBody({required this.file, required this.initial});

  @override
  State<_LocalMetadataBody> createState() => _LocalMetadataBodyState();
}

class _LocalMetadataBodyState extends State<_LocalMetadataBody> {
  late final _title = TextEditingController(
    text: '${widget.initial['title'] ?? ''}',
  );
  late final _author = TextEditingController(
    text: '${widget.initial['author'] ?? ''}',
  );
  late final _artist = TextEditingController(
    text: '${widget.initial['artist'] ?? ''}',
  );
  late final _description = TextEditingController(
    text: '${widget.initial['description'] ?? ''}',
  );
  late final _genres = TextEditingController(
    text: ((widget.initial['genre'] as List?) ?? const []).join(', '),
  );
  late final _status = '${widget.initial['status'] ?? '0'}'.live;

  @override
  void dispose() {
    _title.dispose();
    _author.dispose();
    _artist.dispose();
    _description.dispose();
    _genres.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final data = <String, dynamic>{
      ...widget.initial,
      'title': _title.text.trim(),
      'author': _author.text.trim(),
      'artist': _artist.text.trim(),
      'description': _description.text.trim(),
      'genre': [
        for (final g in _genres.text.split(','))
          if (g.trim().isNotEmpty) g.trim(),
      ],
      'status': _status.value,
    };
    try {
      await widget.file.writeAsString(
        const JsonEncoder.withIndent('  ').convert(data),
        flush: true,
      );
      if (mounted) popPage(context);
      snackString('Saved details.json');
    } catch (e) {
      snackString('Could not save metadata: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.72,
      ),
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          Dimens.pagePad,
          Dimens.gapXs,
          Dimens.pagePad,
          Dimens.gapLg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _title,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            SizedBox(height: Dimens.gapSm),
            TextField(
              controller: _author,
              decoration: const InputDecoration(labelText: 'Author'),
            ),
            SizedBox(height: Dimens.gapSm),
            TextField(
              controller: _artist,
              decoration: const InputDecoration(labelText: 'Artist'),
            ),
            SizedBox(height: Dimens.gapSm),
            TextField(
              controller: _genres,
              decoration: const InputDecoration(
                labelText: 'Genres (comma-separated)',
              ),
            ),
            SizedBox(height: Dimens.gapSm),
            Watch(
              () => DropdownButtonFormField<String>(
                initialValue: _status.value,
                decoration: const InputDecoration(labelText: 'Status'),
                items: const [
                  DropdownMenuItem(value: '0', child: Text('Unknown')),
                  DropdownMenuItem(value: '1', child: Text('Ongoing')),
                  DropdownMenuItem(value: '2', child: Text('Completed')),
                  DropdownMenuItem(value: '3', child: Text('Licensed')),
                  DropdownMenuItem(value: '4', child: Text('Publishing finished')),
                  DropdownMenuItem(value: '5', child: Text('Cancelled')),
                  DropdownMenuItem(value: '6', child: Text('On hiatus')),
                ],
                onChanged: (v) {
                  if (v != null) _status.value = v;
                },
              ),
            ),
            SizedBox(height: Dimens.gapSm),
            TextField(
              controller: _description,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            SizedBox(height: Dimens.gap),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save_rounded),
              label: const Text('Save details.json'),
            ),
          ],
        ),
      ),
    );
  }
}
