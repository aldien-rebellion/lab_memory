# Labs Memory

All my Flutter lab projects merged into one app (a hub that lists each lab and opens it).
Kept as a memory archive. Each lab lives in `lib/labs/<name>/` with its original code.

Labs: account, dring_cafe, finalex, flutter_application_1/2, lab5, lab7, lab8, lab9 (+copy),
lab10, lab12 (+test), lab14 (+example), listview, testmidterm.

## Run

```
flutter pub get
flutter run
```

## Secrets (not in the repo)

Copy `secrets.example.json` to `secrets.json` (git-ignored), fill it in, then:

```
flutter run --dart-define-from-file=secrets.json
```

- Lab 12 / 12 test: `EXCHANGE_RATE_API_KEY` (exchangerate-api.com)
- Lab 9 + Lab 10: one shared Firebase project (`FIREBASE_*` values). Enable Email/Password Auth and Firestore in it.
- Lab 14, Final Exam need a local Node auth server on port 3000 (not included).

## Merge notes

- `http` unified to ^1.6.0; `cool_alert` replaced by a plain `AlertDialog` (its `flare_flutter` dependency no longer compiles).
- Removed: `flare_flutter` git dependency, `flutter_native_splash`, `flutter_launcher_icons`, and the unused `fake_main.dart`.


