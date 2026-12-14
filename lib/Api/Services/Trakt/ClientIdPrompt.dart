import 'dart:async';

import 'package:flutter/material.dart';

import '../../../Core/State/State.dart';
import '../../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../../Utils/Function.dart';
import '../../../Utils/Functions/SnackBar.dart';
import '../../../Widgets/Components/AlertDialogBuilder.dart';
import 'Prefs.dart';

const traktAppsUrl = 'https://trakt.tv/oauth/applications';
const traktRedirectUris = 'dartotsu://trakt\nhttp://localhost:43721/trakt';

Future<bool> ensureTraktClientId() async {
  if (TraktPref.clientId.value.trim().isNotEmpty) return true;
  final context = appContext;
  if (context == null) return true;
  final controller = TextEditingController();
  final done = Completer<bool>();
  final dialog = AlertDialogBuilder(context)
    ..setTitle(getString.traktSetupTitle)
    ..setCustomView(
      Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SelectableText(getString.traktSetupHelp(traktRedirectUris)),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: () => openLinkInBrowser(traktAppsUrl),
            icon: const Icon(Icons.open_in_new_rounded, size: 18),
            label: Text(getString.traktCreateApp),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            decoration: InputDecoration(labelText: getString.traktClientId),
          ),
        ],
      ),
    )
    ..setNegativeButton(getString.cancel, () => done.complete(false))
    ..setPositiveButton(getString.signIn, () {
      final id = controller.text.trim();
      if (id.isEmpty) {
        snackString(getString.traktClientIdMissing);
        done.complete(false);
        return;
      }
      TraktPref.clientId.rx.value = id;
      done.complete(true);
    })
    ..setOnDismissListener(() {
      if (!done.isCompleted) done.complete(false);
    });
  unawaited(dialog.show());
  final ok = await done.future;
  controller.dispose();
  return ok;
}
