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
- Lab 10: `LAB10_*` Firebase values
- Lab 9: `LAB9_*` Firebase values
- Only one Firebase project can be active per launch: restart the app to switch between Lab 9 and Lab 10.
- Lab 14, Final Exam need a local Node auth server on port 3000 (not included).

## Merge notes

- `lottie` pinned to ^2.7.0 (required by `cool_alert`); `http` unified to ^1.6.0.
- Removed: `flare_flutter` git dependency, `flutter_native_splash`, `flutter_launcher_icons`, and the unused `fake_main.dart`.
