import 'package:flutter/material.dart';

import '../device.dart';
import '../l10n/app_localizations.dart';
import '../ui/language_picker.dart';
import '../ui/theme.dart';
import '../window_bridge.dart';

/// Configurações do aplicativo.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, required this.dev});

  final MoondropDevice dev;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: dev,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
        children: [
          McHeader(strings.settings),
          const SizedBox(height: 8),
          McCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Column(children: [
              LanguagePicker(dev: dev),
              SwitchListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                title: Text(strings.autoConnect),
                subtitle: Text(strings.autoConnectHint,
                    style: const TextStyle(color: Mc.sub)),
                value: dev.autoConnect,
                onChanged: dev.setAutoConnect,
              ),
              SwitchListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                title: Text(strings.closeToTray),
                subtitle: Text(strings.closeToTrayHint,
                    style: const TextStyle(color: Mc.sub)),
                value: dev.closeToTray,
                onChanged: dev.setCloseToTray,
              ),
            ]),
          ),
          const SizedBox(height: 14),
          McCard(
            child: Row(children: [
              Expanded(
                child: Text(strings.compactPanel,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
              PillButton(strings.open, onTap: () => WindowBridge.setCompact(true)),
            ]),
          ),
          const SizedBox(height: 14),
          McCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(strings.about, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
              const SizedBox(height: 10),
              Text(
                strings.aboutDetails,
                style: const TextStyle(color: Mc.sub, height: 1.4),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
