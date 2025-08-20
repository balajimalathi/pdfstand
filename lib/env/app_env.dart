import 'package:firebase_core_platform_interface/firebase_core_platform_interface.dart';
import 'package:pdfstand/env/app_env.dart';

enum AppEnvType {
  dev,
  uat,
  cug,
  prod,
}

abstract class AppEnvironment{
  factory AppEnvironment() {
    if (_instance == null) {
      throw 'Environment not initialized';
    }

    return _instance!;
  }

  AppEnvironment.public() {
    if (_instance != null) {
      throw 'Environment already set';
    }

    _instance = this;
  }

  static AppEnvironment? _instance;

  AppEnvType get appEnvType;

  String get baseUrl => _baseUrl ?? '';

  String? _baseUrl;

  set baseUrl(value) => _baseUrl = value;


  String get supabaseUrl => _supabaseUrl ?? '';

  String? _supabaseUrl;

  set supabaseUrl(value) => _supabaseUrl = value;

  //-----------------------------------------------------------------

  String get supabaseAnonKey => _supabaseAnonKey ?? '';

  String? _supabaseAnonKey;

  set supabaseAnonKey(value) => _supabaseAnonKey = value;

  //-----------------------------------------------------------------

  String get supaWebClientId => _supaWebClientId ?? '';

  String? _supaWebClientId;

  set supaWebClientId(value) => _supaWebClientId = value;

  FirebaseOptions get firebaseOptions;
}
