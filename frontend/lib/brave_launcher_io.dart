import 'dart:io';
import 'package:flutter/services.dart';

bool get isFlutterTestEnv => Platform.environment.containsKey('FLUTTER_TEST');

const MethodChannel _browserChannel = MethodChannel(
  'com.example.frontend/browser',
);

Future<bool> launchUrlInBraveNative(Uri url, {bool useCustomTab = true}) async {
  if (Platform.isAndroid) {
    try {
      final opened = await _browserChannel.invokeMethod<bool>(
        'openInBraveCustomTab',
        {'url': url.toString(), 'useCustomTab': useCustomTab},
      );
      return opened == true;
    } catch (_) {
      return false;
    }
  }
  if (Platform.isWindows) {
    final env = Platform.environment;
    final candidates = <String>[
      if ((env['PROGRAMFILES'] ?? '').isNotEmpty)
        '${env['PROGRAMFILES']}\\BraveSoftware\\Brave-Browser\\Application\\brave.exe',
      if ((env['PROGRAMFILES(X86)'] ?? '').isNotEmpty)
        '${env['PROGRAMFILES(X86)']}\\BraveSoftware\\Brave-Browser\\Application\\brave.exe',
      if ((env['LOCALAPPDATA'] ?? '').isNotEmpty)
        '${env['LOCALAPPDATA']}\\BraveSoftware\\Brave-Browser\\Application\\brave.exe',
    ];
    for (final exePath in candidates) {
      if (File(exePath).existsSync()) {
        try {
          await Process.start(
            exePath,
            ['--app=${url.toString()}'],
            mode: ProcessStartMode.detached,
          );
          return true;
        } catch (_) {}
      }
    }
  }
  return false;
}
