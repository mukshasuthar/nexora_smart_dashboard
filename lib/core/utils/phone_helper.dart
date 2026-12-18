import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/core/extensions/context_extensions.dart';
import 'package:nexora_smart_dashboard/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

class PhoneHelper {
  PhoneHelper._();

  static Future<void> openDialPad(
    BuildContext context, {
    required String phoneNumber,
    required String contactName,
  }) async {
    final cleanNumber = phoneNumber.replaceAll(RegExp(r'[^0-9+]'), '');
    final uri = Uri(scheme: 'tel', path: cleanNumber);

    try {
      final opened = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!opened && context.mounted) {
        final t = AppLocalizations.of(context);
        context.showSnack('${t.callingDriver(contactName)} ($phoneNumber)');
      }
    } catch (_) {
      if (context.mounted) {
        final t = AppLocalizations.of(context);
        context.showSnack('${t.callingDriver(contactName)} ($phoneNumber)');
      }
    }
  }
}
