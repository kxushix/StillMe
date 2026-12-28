# Still Me

Find yourself beyond the scroll.

Still Me helps people understand their distraction patterns and take back control of their attention and time.

Platforms: **Android and iOS only.** Usage tracking and app blocking depend on OS features that do not exist on web or desktop. See `.claude/rules/platform.md`.

---

## Getting started

The project uses [FVM](https://fvm.app). The Flutter version is pinned in `.fvmrc`.

```sh
fvm install
fvm flutter pub get
```

The app has no flavors. Run it with:

```sh
fvm flutter run
```

---

## Project structure

```
lib/
├── app/          # App widget, bootstrap, router, dependency injection
├── core/         # Shared code: errors, logging, theme, l10n, ...
├── features/     # One folder per feature: data / domain / presentation
└── main.dart     # Composition root
test/             # Same layout as lib/
```

Engineering rules: `CLAUDE.md` and `.claude/rules/`.

---

## Checks

Run these before you open a pull request:

```sh
fvm dart run build_runner build --delete-conflicting-outputs
fvm dart format .
fvm flutter analyze
fvm flutter test --coverage
dart run bloc_tools:bloc lint .
```

There is no CI pipeline yet. Run these checks before you open a pull request. Keep 100% coverage of the files that the tests import. Generated `*.g.dart` files are excluded from coverage.

## Generated code

Generated files are committed, so a fresh clone builds without a code-generation step. Never edit them by hand.

```sh
# drift database code
fvm dart run build_runner build --delete-conflicting-outputs

# Pigeon (native API) code, one command per file in pigeons/
fvm dart run pigeon --input pigeons/backup_exclusion.dart
```

Pull request titles must use [Conventional Commits](https://www.conventionalcommits.org) (for example `feat: add focus session timer`).

---

## Translations

All user-visible text goes in `lib/core/common/l10n/arb/app_en.arb`. English is the only locale.

1. Add the key and a description to `app_en.arb`:

   ```arb
   "homeAppBarTitle": "Home",
   "@homeAppBarTitle": {
     "description": "Text shown in the AppBar of the Home Page"
   }
   ```

2. Use it in a widget:

   ```dart
   import 'package:stillme/core/common/l10n/l10n.dart';

   Text(context.l10n.homeAppBarTitle);
   ```

`fvm flutter pub get` and `fvm flutter run` regenerate the localization code in `lib/core/common/l10n/gen/`. Do not commit that folder.

To add a locale, add `app_<locale>.arb` in the same folder and add the locale to `CFBundleLocalizations` in `ios/Runner/Info.plist`.
