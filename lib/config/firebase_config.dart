import 'package:firebase_core/firebase_core.dart';
import 'package:pdfstand/env/app_env.dart';

/// Created by Balaji Malathi on 4/18/2025 at 19:48.
Future initFirebase({AppEnvironment? appEnv}) async {
  await Firebase.initializeApp(
    name: 'Firebase_${appEnv?.appEnvType.name ?? 'dev'}',
    options: AppEnvironment().firebaseOptions,
  );
}
