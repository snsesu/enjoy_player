import 'dart:convert';
import 'dart:io';

import 'package:enjoy_player/core/application/app_language_catalog.dart';
import 'package:enjoy_player/core/presentation/language_labels.dart';
import 'package:enjoy_player/l10n/app_localizations.dart';
import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    hide GlobalCupertinoLocalizations, GlobalMaterialLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Guards the Persian (fa) interface added on top of the English/Chinese
/// locales: the ARB must stay complete, every placeholder must survive
/// translation, the framework must actually localize fa, and the display
/// locale list must stay reachable from the pickers.
void main() {
  // Reads an ARB straight from disk. This runs at load time (before any test
  // body), so it must not call `expect` — flutter_test rejects matchers
  // outside a test. A missing file is a setup error, not an assertion.
  Map<String, dynamic> readArb(String locale) {
    final file = File('lib/l10n/app_$locale.arb');
    if (!file.existsSync()) {
      throw StateError('${file.path} is missing');
    }
    return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  }

  final en = readArb('en');

  List<String> messageKeys(Map<String, dynamic> arb) =>
      arb.keys.where((k) => !k.startsWith('@')).toList(growable: false);

  group('app_fa.arb', () {
    test('declares the fa locale', () {
      expect(readArb('fa')['@@locale'], 'fa');
    });

    test('carries exactly the template key set', () {
      final fa = readArb('fa');
      expect(
        messageKeys(fa).toSet(),
        messageKeys(en).toSet(),
        reason: 'every app_en.arb key needs a Persian string',
      );
    });

    test('has no empty strings', () {
      final fa = readArb('fa');
      for (final key in messageKeys(fa)) {
        final value = fa[key];
        expect(value, isA<String>(), reason: '$key is not a string');
        expect((value as String).trim(), isNotEmpty, reason: '$key is empty');
      }
    });

    test('translates the high-traffic interface strings', () {
      final fa = readArb('fa');
      final arabicScript = RegExp(r'[\u0600-\u06FF]');
      // Strings every screen shows; a missing translation here would leave
      // English in the Persian UI, which is exactly what this work removes.
      // `appTitle` is the product name ("Enjoy Player") and stays Latin in
      // every locale, so it is checked separately below.
      const sample = <String>[
        'libraryTitle',
        'homeTitle',
        'settingsTitle',
        'play',
        'pause',
        'retry',
        'error',
        'loading',
        'transcript',
        'vocabularyTitle',
        'authSignInCta',
        'profileTitle',
        'discoverTitle',
        'progressTitle',
        'progressMistakesTitle',
        'progressHistoryTitle',
      ];
      for (final key in sample) {
        expect(
          arabicScript.hasMatch(fa[key] as String),
          isTrue,
          reason: '$key is still Latin: ${fa[key]}',
        );
      }
      expect(fa['appTitle'], en['appTitle'], reason: 'the product name stays');
    });

    test('keeps every template placeholder', () {
      final fa = readArb('fa');
      for (final key in messageKeys(en)) {
        final meta = en['@$key'];
        if (meta is! Map) continue;
        final placeholders = meta['placeholders'];
        if (placeholders is! Map) continue;
        for (final name in placeholders.keys) {
          expect(
            (fa[key] as String).contains('{$name}') ||
                (fa[key] as String).contains('{$name,'),
            isTrue,
            reason: '$key lost the {$name} placeholder',
          );
        }
      }
    });
  });

  group('framework support', () {
    test('material, widgets and cupertino localizations support fa', () {
      expect(
        GlobalMaterialLocalizations.delegate.isSupported(const Locale('fa')),
        isTrue,
      );
      expect(
        GlobalWidgetsLocalizations.delegate.isSupported(const Locale('fa')),
        isTrue,
      );
      expect(
        GlobalCupertinoLocalizations.delegate.isSupported(const Locale('fa')),
        isTrue,
      );
    });

    test(
      'generated localizations expose fa and fall back to it first',
      () async {
        final supported = AppLocalizations.supportedLocales;
        expect(supported, contains(const Locale('fa')));
        expect(
          supported.first,
          const Locale('fa'),
          reason: 'fa is the first supported locale, so it is the fallback',
        );
        final fa = await AppLocalizations.delegate.load(const Locale('fa'));
        expect(fa.appTitle, isNotEmpty);
        expect(fa.libraryTitle, isNot('Library'));
      },
    );
  });

  group('display locale wiring', () {
    test('fa is selectable and is the first-run default', () {
      final tags = kAppDisplayLocales.map(localeToBcp47).toList();
      expect(tags, contains('fa'));
      expect(localeToBcp47(kAppDefaultDisplayLocale), 'fa');
      expect(
        displayLocaleFromRawOrDefault(null),
        const Locale('fa'),
        reason: 'no stored preference resolves to the Persian interface',
      );
    });

    test('display dropdown values round-trip through the catalog', () {
      for (final loc in kAppDisplayLocales) {
        final tag = localeToBcp47(loc);
        expect(displayLocaleFromRawOrDefault(tag), loc);
      }
    });

    test(
      'every display locale has a localized label in every locale',
      () async {
        for (final locale in AppLocalizations.supportedLocales) {
          final l10n = await AppLocalizations.delegate.load(locale);
          for (final loc in kAppDisplayLocales) {
            final tag = localeToBcp47(loc);
            final label = displayLanguageLabel(l10n, tag);
            expect(
              label.trim(),
              isNotEmpty,
              reason: '$tag has no label in ${locale.languageCode}',
            );
            expect(
              label,
              isNot(tag),
              reason:
                  '$tag fell through to the raw tag in ${locale.languageCode}',
            );
          }
        }
      },
    );

    test('Persian label is Persian in the Persian interface', () async {
      final fa = await AppLocalizations.delegate.load(const Locale('fa'));
      expect(displayLanguageLabel(fa, 'fa'), 'فارسی');
      expect(displayLanguageLabel(fa, 'en-US'), isNot('en-US'));
      expect(displayLanguageLabel(fa, 'zh-CN'), isNot('zh-CN'));
    });
  });
}
