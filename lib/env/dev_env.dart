import 'package:firebase_core/firebase_core.dart';
import 'package:pdfstand/config/firebase/dev_firebase_options.dart';

import 'app_env.dart';

/// Created by Balaji Malathi on 4/18/2025 at 19:26.
class DevEnvironment extends AppEnvironment {
  DevEnvironment() : super.public();

  @override
  AppEnvType get appEnvType => AppEnvType.dev;

  @override
  String get baseUrl => '';

  @override
  FirebaseOptions get firebaseOptions => DevFirebaseOptions.currentPlatform;

  @override
  String get supabaseUrl => 'https://qlvezlipeqsybdxwcfkq.supabase.co';

  @override
  String get supabaseAnonKey => 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFsdmV6bGlwZXFzeWJkeHdjZmtxIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDk4MjQ3MTcsImV4cCI6MjA2NTQwMDcxN30.x6JpbXcghPzn7psgW6MGVWWw7OnDbL_Uo5nerQ356P8';

  @override
  String get supaWebClientId => '449223671429-c1upeg9bn0ff1t2nlppm6o955re0mp2n.apps.googleusercontent.com';

}
