import 'package:firebase_core/firebase_core.dart';
import 'package:pdfstand/config/firebase/prod_firebase_options.dart';

import 'app_env.dart';

/// Created by Balaji Malathi on 4/18/2025 at 19:26.
class ProdEnvironment extends AppEnvironment {
  ProdEnvironment() : super.public();

  @override
  AppEnvType get appEnvType => AppEnvType.dev;

  @override
  String get baseUrl => '';

  @override
  FirebaseOptions get firebaseOptions => ProdFirebaseOptions.currentPlatform;

  @override
  String get supabaseUrl => 'https://zrjlrxiomjjniciswili.supabase.co';

  @override
  String get supabaseAnonKey => 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InpyamxyeGlvbWpqbmljaXN3aWxpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTA5MzQ1MjksImV4cCI6MjA2NjUxMDUyOX0.Wg9Lzzuin6LBlrQ3biJJsoMcC4xkI8ZyG-eIhP4aHoU';

  @override
  String get supaWebClientId => '449223671429-c1upeg9bn0ff1t2nlppm6o955re0mp2n.apps.googleusercontent.com';

}
