import 'dart:async';

import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../Logger.dart';

Future<void> openLinkInBrowser(String url) async {
  var uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
    logger('Opening $url in your browser!');
  } else {
    logger(
      'Oops! I couldn\'t open $url. Maybe it\'s broken?',
      logLevel: LogLevel.error,
    );
  }
}

void shareLink(String link) => SharePlus.instance.share(
  ShareParams(uri: Uri.parse(link), downloadFallbackEnabled: true),
);

void shareText(String text) =>
    SharePlus.instance.share(ShareParams(text: text));

void shareFile(String path, String text) => SharePlus.instance.share(
  ShareParams(text: text, files: [XFile(path)], downloadFallbackEnabled: true),
);

/// An extension's link or picture, which may be relative to the source's site.
/// Keep the original wherever it is handed back to the source.
String? sourceUrl(String? base, String? url) {
  if (url == null || url.isEmpty) return url;
  if (url.startsWith('//')) return 'https:$url';
  if (RegExp(r'^[a-zA-Z][a-zA-Z0-9+.-]*:').hasMatch(url)) return url;
  final root = webUrl(base);
  if (root == null) return url;
  return '${root.replaceFirst(RegExp(r'/+$'), '')}/'
      '${url.replaceFirst(RegExp(r'^/+'), '')}';
}

String? webUrl(String? raw) {
  final value = raw?.trim();
  if (value == null || value.isEmpty) return null;
  final uri = Uri.tryParse(value);
  if (uri == null || !uri.hasAuthority || uri.host.isEmpty) return null;
  return uri.scheme == 'http' || uri.scheme == 'https' ? value : null;
}

Future<String>? _envFile;

Future<String?> loadEnv(String prop) async {
  try {
    final envString = await (_envFile ??= rootBundle.loadString('.env'));
    for (final line in envString.split('\n')) {
      final parts = line.split('=');
      if (parts.length < 2 || parts[0].trim() != prop) continue;
      return parts[1].trim();
    }
    return null;
  } catch (e) {
    return null;
  }
}

const kDonateUrl = 'https://www.buymeacoffee.com/aayush262';
const kUpiId = 'aayush2622@ybl';
const kUpiPayUrl =
    'https://intradeus.github.io/http-protocol-redirector/?r=upi://pay?pa=$kUpiId&tn=Thanks%20for%20this%20amazing%20app!%20Much%20love%20to%20Dartotsu';

String formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
  if (bytes < 1024 * 1024 * 1024) {
    return '${(bytes / 1024 / 1024).toStringAsFixed(1)} MB';
  }
  return '${(bytes / 1024 / 1024 / 1024).toStringAsFixed(2)} GB';
}

extension KotlinStd<T> on T {
  R let<R>(R Function(T it) block) => block(this);

  T also(void Function(T it) block) {
    block(this);
    return this;
  }
}
