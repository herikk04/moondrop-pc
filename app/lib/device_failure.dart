enum DeviceError {
  invalidAddress,
  timeout,
  winsock,
  socket,
  connection,
  closed,
  noResponse,
  bandsNotConfirmed,
  presetNotApplied,
  modeNotApplied,
  command,
}

class DeviceFailure implements Exception {
  const DeviceFailure(this.kind, [this.code]);

  final DeviceError kind;
  final int? code;
}
