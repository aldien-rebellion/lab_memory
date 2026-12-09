import 'package:firebase_core/firebase_core.dart';

/// Firebase credentials are NOT stored in the repo.
/// Pass them at run time, e.g.
///   flutter run --dart-define-from-file=secrets.json
/// (see README.md and secrets.example.json).
///
/// Only one Firebase project can be active per app launch (default app),
/// so restart the app when switching between lab10 and lab9.
const _lab10 = FirebaseOptions(
  apiKey: String.fromEnvironment('LAB10_API_KEY'),
  appId: String.fromEnvironment('LAB10_APP_ID'),
  messagingSenderId: String.fromEnvironment('LAB10_SENDER_ID'),
  projectId: String.fromEnvironment('LAB10_PROJECT_ID'),
);

const _lap9 = FirebaseOptions(
  apiKey: String.fromEnvironment('LAB9_API_KEY'),
  appId: String.fromEnvironment('LAB9_APP_ID'),
  messagingSenderId: String.fromEnvironment('LAB9_SENDER_ID'),
  projectId: String.fromEnvironment('LAB9_PROJECT_ID'),
);

Future<FirebaseApp> ensureFirebase(String lab) async {
  if (Firebase.apps.isNotEmpty) return Firebase.app();
  return Firebase.initializeApp(options: lab == 'lab10' ? _lab10 : _lap9);
}
