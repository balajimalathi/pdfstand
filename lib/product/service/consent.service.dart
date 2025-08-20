import 'package:flutter/material.dart';
import 'package:pdfstand/core/storage/storage_manager.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:toastification/toastification.dart';

import 'notification.service.dart';

/// Created by Balaji Malathi on 8/8/2025 at 16:35.

abstract class IConsentService {
  Future<void> init();

  Future<void> requestNotificationPermission();

  Future<void> requestStoragePermission();

  Future<void> requestSmsConsent();

  Future<void> requestLocationConsent();

  Future<bool> hasConsent(String type);

  Future<void> setConsent(String type, bool value);

  Future<Map<String, bool>> getAllConsents();
}

class ConsentService extends IConsentService {
  static final ConsentService instance = ConsentService._init();

  ConsentService._init() {
    _prefs = StorageManager.instance;
  }

  final Map<String, bool> _consents = {};
  late StorageManager _prefs;

  static const _keys = {
    "analytics": "consent_analytics",
    "notifications": "consent_notifications",
    "storage": "consent_storage",
    "sms": "consent_sms",
    "location": "consent_location",
  };

  @override
  Future<void> init() async {
    instance._prefs = StorageManager.instance;
    for (var entry in _keys.entries) {
      _consents[entry.key] = await instance._prefs.get(entry.value);
    }
  }

  @override
  Future<void> requestNotificationPermission() async {
    final status = await Permission.notification.request();
    _setConsent("notifications", status.isGranted);
    if (status.isGranted) {
      await NotificationService.instance.initialize();
    }
  }

  @override
  Future<void> requestStoragePermission() async {
    final status = await Permission.storage.request();
    _setConsent("storage", status.isGranted);
  }

  @override
  Future<void> requestSmsConsent() async {
    if (await hasConsent("sms")) {
      return;
    }
    final status = await Permission.sms.request();
    _setConsent("sms", status.isGranted);

    // If granted, initialize notifications
    if (status.isGranted) {
      await NotificationService.instance.initialize();
    } else {
      toastification.show(
        style: ToastificationStyle.simple,
        title: const Text(
          "🥺 Please enable notification permission to receive reminders",
        ),
        autoCloseDuration: const Duration(seconds: 3),
      );
    }
  }

  @override
  Future<void> requestLocationConsent() async {
    final status = await Permission.location.request();
    _setConsent("location", status.isGranted);
  }

  @override
  Future<bool> hasConsent(String type) async {
    return _consents[type] ?? false;
  }

  void _setConsent(String type, bool value) {
    _consents[type] = value;
    _prefs.set(_keys[type]!, value);
  }

  @override
  Future<void> setConsent(String type, bool value) {
    return _prefs.set(_keys[type]!, value);
  }

  @override
  Future<Map<String, bool>> getAllConsents() async {
    final result = <String, bool>{};

    // Get new values
    for (var entry in _keys.entries) {
      _consents[entry.key] = (await _prefs.get<bool>(entry.value)) ?? false;
    }

    for (var type in _keys.keys) {
      result[type] = _consents[type] ?? false;
    }
    return result;
  }
}
