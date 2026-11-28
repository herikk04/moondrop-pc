import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moondrop_pc/device.dart';
import 'package:moondrop_pc/device_failure.dart';
import 'package:moondrop_pc/l10n/app_localizations.dart';
import 'package:moondrop_pc/main.dart';
import 'package:moondrop_pc/spp_windows.dart';
import 'package:moondrop_pc/window_bridge.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('moondrop/window');
  final messenger = TestDefaultBinaryMessengerBinding
      .instance.defaultBinaryMessenger;

  for (final (code, settings, language, tray) in [
    ('ru', 'Настройки', 'Язык', ['Открыть MOONDROP', 'Компактный режим', 'Выход']),
    ('en', 'Settings', 'Language', ['Open MOONDROP', 'Compact mode', 'Quit']),
    ('pt', 'Configurações', 'Idioma', ['Abrir MOONDROP', 'Modo compacto', 'Sair']),
  ]) {
    testWidgets('$code settings are accessible at compact and narrow widths',
        (tester) async {
      final dev = MoondropDevice()..loadDemo();
      final calls = <MethodCall>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call);
        return null;
      });
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(392, 680);
      addTearDown(() {
        messenger.setMockMethodCallHandler(channel, null);
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
        WindowBridge.compact.value = false;
        dev.dispose();
      });

      await tester.pumpWidget(MaterialApp(
        locale: Locale(code),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Shell(dev: dev),
      ));
      await tester.pumpAndSettle();
      expect(calls.last.method, 'setTrayLabels');
      expect(calls.last.arguments, tray);

      await tester.tap(find.text(settings));
      await tester.pumpAndSettle();
      expect(find.text(language), findsOneWidget);
      expect(tester.takeException(), isNull);

      WindowBridge.compact.value = true;
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(settings).first);
      await tester.pumpAndSettle();
      expect(find.text(language), findsOneWidget);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  test('invalid Bluetooth addresses fail before opening a socket', () async {
    await expectLater(
      SppConnection.connect('not an address'),
      throwsA(isA<DeviceFailure>().having(
        (failure) => failure.kind,
        'kind',
        DeviceError.invalidAddress,
      )),
    );
  });
}
