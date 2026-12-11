import 'dart:io';

mixin ProvdAddress {
  /// Fallback for when the session did not export a usable HOME: the first
  /// initial-setup session's home, where provd's compiled-in default
  /// socket lives.
  static const _defaultHome = '/run/gdm3/home/gnome-initial-setup';

  /// The provd gRPC socket lives in the wizard session's home, which GDM
  /// allocates per initial-setup session (gnome-initial-setup, then
  /// gnome-initial-setup-2, ...). The session's systemd unit tells provd
  /// the same path (PROVD_PATHS_SOCKET=%h/desktop-provision/init.socket),
  /// so derive it from $HOME here instead of hardcoding one session's
  /// home: after a GDM restart the hardcoded path is gone and the UI
  /// never reaches the backend.
  static String get _sessionHome {
    final home = Platform.environment['HOME'];
    return home == null || home.isEmpty ? _defaultHome : home;
  }

  static final socketAddress = InternetAddress(
    '$_sessionHome/desktop-provision/init.socket',
    type: InternetAddressType.unix,
  );
  static const port = 443;
}
