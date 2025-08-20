import 'dart:io';
import 'package:flutter/material.dart';
import 'package:freerasp/freerasp.dart';
import 'package:flutter/services.dart';

/// Created by Balaji Malathi on 6/27/2025 at 11:38.
class SecurityService {
  static final SecurityService _instance = SecurityService._internal();
  factory SecurityService() => _instance;
  SecurityService._internal();

  bool _initialized = false;

  Future<void> init(BuildContext context) async {
    if (_initialized) return;
    _initialized = true;

    final callback = ThreatCallback(
      onHooks: () => _handleThreat(context, 'Hooking framework detected'),
      onDebug: () => _handleThreat(context, 'Debugger detected'),
      onPasscode: () => _handleThreat(context, 'No passcode set on device'),
      onDeviceID: () => _handleThreat(context, 'Device ID mismatch'),
      onSimulator: () => _handleThreat(context, 'Running on simulator'),
      onAppIntegrity: () => _handleThreat(context, 'App integrity check failed'),
      onObfuscationIssues: () => _handleThreat(context, 'Code obfuscation issues'),
      onDeviceBinding: () => _handleThreat(context, 'Device binding failed'),
      onUnofficialStore: () => _handleThreat(context, 'App installed from unofficial store'),
      onPrivilegedAccess: () => _handleThreat(context, 'Privileged access (root/jailbreak) detected'),
      onSecureHardwareNotAvailable: () => _handleThreat(context, 'Secure hardware not available'),
      onSystemVPN: () => _handleThreat(context, 'System VPN detected'),
      onDevMode: () => _handleThreat(context, 'Developer mode is enabled'),
      onADBEnabled: () => _handleThreat(context, 'ADB is enabled'),
      onMalware: (List<SuspiciousAppInfo?> apps) => _handleThreat(context, 'Malware detected: ${apps.map((a) => a?.packageInfo.appName).join(', ')}'),
      onScreenshot: () => _handleThreat(context, 'Screenshot detected'),
      onScreenRecording: () => _handleThreat(context, 'Screen recording detected'),
    );

     Talsec.instance.attachListener(callback);
  }

  void _handleThreat(BuildContext context, String message) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Security Alert'),
        content: Text('$message.\nThe app will now close.'),
        actions: [
          TextButton(
            onPressed: () {
              if (Platform.isAndroid) {
                SystemNavigator.pop();
              } else if (Platform.isIOS) {
                exit(0);
              }
            },
            child: const Text('Exit'),
          ),
        ],
      ),
    );
  }
}
