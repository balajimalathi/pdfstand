import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io';

/// Created by Balaji Malathi on 4/23/2025 at 13:11.
class DeviceInfoService {
  DeviceInfoService._privateConstructor();
  static final DeviceInfoService instance = DeviceInfoService._privateConstructor();

  final DeviceInfoPlugin _deviceInfoPlugin = DeviceInfoPlugin();

  Future<DeviceInfo> getDeviceInfo() async {
    try {
      if (Platform.isAndroid) {
        final android = await _deviceInfoPlugin.androidInfo;
        return DeviceInfo(
          platform: 'android',
          deviceId: android.id,
          manufacturer: android.manufacturer,
          model: android.model,
          osVersion: android.version.release,
          sdk: android.version.sdkInt.toString(),
        );
      } else if (Platform.isIOS) {
        final ios = await _deviceInfoPlugin.iosInfo;
        return DeviceInfo(
          platform: 'ios',
          deviceId: ios.identifierForVendor ?? '',
          manufacturer: 'Apple',
          model: ios.model ?? '',
          osVersion: ios.systemVersion ?? '',
          sdk: '',
        );
      } else {
        return DeviceInfo(
          platform: 'unknown',
          deviceId: '',
          manufacturer: '',
          model: '',
          osVersion: '',
          sdk: '',
        );
      }
    } catch (e) {
      return DeviceInfo(
        platform: 'unknown',
        deviceId: '',
        manufacturer: '',
        model: '',
        osVersion: '',
        sdk: '',
      );
    }
  }
}

class DeviceInfo {
  final String platform; // "android" or "ios"
  final String deviceId;
  final String manufacturer;
  final String model;
  final String osVersion;
  final String? sdk;

  const DeviceInfo({
    required this.platform,
    required this.deviceId,
    required this.manufacturer,
    required this.model,
    required this.osVersion,
    this.sdk,
  });

  factory DeviceInfo.fromJson(Map<String, dynamic> json) {
    return DeviceInfo(
      platform: json['platform'],
      deviceId: json['device_id'],
      manufacturer: json['manufacturer'],
      model: json['model'],
      osVersion: json['os_version'],
      sdk: json['sdk'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'platform': platform,
      'device_id': deviceId,
      'manufacturer': manufacturer,
      'model': model,
      'os_version': osVersion,
      if (sdk != null) 'sdk': sdk,
    };
  }
}
