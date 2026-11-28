import 'package:intl/intl.dart';

import '../device_failure.dart';
import '../gaia.dart';
import 'app_localizations.dart';

extension LocalizedDevice on AppLocalizations {
  String presetName(int id) => switch (id) {
    0 => referencePreset,
    kCustomPreset => customPreset,
    _ => numberedPreset(id),
  };

  String equalizerTitle(int? id) =>
      id == null ? equalizer : '$equalizer · ${presetName(id)}';

  String earbudSide(int id) => switch (id) {
    1 => leftShort,
    2 => rightShort,
    _ => '$id',
  };

  String decimal(num value, int digits) =>
      NumberFormat.decimalPatternDigits(locale: localeName, decimalDigits: digits)
          .format(value);

  String shortFrequency(int hz) => hz >= 1000
      ? '${decimal(hz / 1000, hz % 1000 == 0 ? 0 : 1)}$kilo'
      : '$hz';

  String frequencyWithUnit(int hz) => hz >= 1000
      ? '${decimal(hz / 1000, hz % 1000 == 0 ? 0 : 1)} $kilohertz'
      : '$hz $hertz';

  String deviceFailure(DeviceFailure failure) => switch (failure.kind) {
    DeviceError.invalidAddress => invalidAddress,
    DeviceError.timeout => connectionTimeout,
    DeviceError.winsock => winsockFailed(failure.code!),
    DeviceError.socket => socketFailed(failure.code!),
    DeviceError.connection => failure.code == null
        ? connectionFailed
        : connectionFailedCode(failure.code!),
    DeviceError.closed => connectionClosed,
    DeviceError.noResponse => noResponse,
    DeviceError.bandsNotConfirmed => bandsNotConfirmed,
    DeviceError.presetNotApplied => presetNotApplied,
    DeviceError.modeNotApplied => modeNotApplied,
    DeviceError.command => commandFailed,
  };
}
