import 'package:flutter/material.dart';

import '../device.dart';
import '../l10n/app_localizations.dart';

class LanguagePicker extends StatelessWidget {
  const LanguagePicker({super.key, required this.dev});

  final MoondropDevice dev;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final options = {
      'system': strings.systemLanguage,
      'ru': 'Русский',
      'en': 'English',
      'pt': 'Português',
    };
    return ValueListenableBuilder<String?>(
      valueListenable: dev.language,
      builder: (context, code, _) => ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        title: Text(strings.language),
        subtitle: DropdownButton<String>(
          value: code ?? 'system',
          isExpanded: true,
          items: [
            for (final option in options.entries)
              DropdownMenuItem(value: option.key, child: Text(option.value)),
          ],
          onChanged: (value) => dev.setLanguage(value == 'system' ? null : value),
        ),
      ),
    );
  }
}
