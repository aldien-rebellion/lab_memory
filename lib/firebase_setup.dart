import 'package:firebase_core/firebase_core.dart';

/// Firebase credentials are NOT stored in the repo.
/// One Firebase project is shared by Lab 9 (Firestore) and Lab 10 (Auth).
/// Pass the values at run time, e.g.
///   flutter run --dart-define-from-file=secrets.json
/// (see README.md and secrets.example.json).
const _options = FirebaseOptions(
  apiKey: String.fromEnvironment('FIREBASE_API_KEY'),
  appId: String.fromEnvironment('FIREBASE_APP_ID'),
  messagingSenderId: String.fromEnvironment('FIREBASE_SENDER_ID'),
  projectId: String.fromEnvironment('FIREBASE_PROJECT_ID'),
);

Future<FirebaseApp> ensureFirebase([String lab = '']) async {
  if (Firebase.apps.isNotEmpty) return Firebase.app();
  return Firebase.initializeApp(options: _options);
}
