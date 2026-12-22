import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Launches external URLs and notifies the user with a SnackBar on failure.
Future<bool> launchExternalLink(
  BuildContext context,
  String url, {
  String? fallbackLabel,
}) async {
  final uri = Uri.tryParse(url);
  bool launched = false;

  if (uri != null) {
    try {
      launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      launched = false;
    }
  }

  if (!launched && context.mounted) {
    final label = fallbackLabel ?? url;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Could not open $label. Please try again.'),
        ),
      );
  }

  return launched;
}
