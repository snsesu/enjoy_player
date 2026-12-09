import 'package:enjoy_player/core/format/practice_duration.dart';
import 'package:enjoy_player/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// The shared duration phrasing must pick the largest sensible unit pair and
/// hand the digits to the generated message (so `fa` renders Persian digits).
void main() {
  late AppLocalizations en;
  late AppLocalizations fa;

  setUpAll(() async {
    en = await AppLocalizations.delegate.load(const Locale('en'));
    fa = await AppLocalizations.delegate.load(const Locale('fa'));
  });

  group('formatPracticeDuration', () {
    test('under a minute stays in seconds', () {
      expect(formatPracticeDuration(en, 45000), '45s');
      expect(formatPracticeDuration(fa, 45000), '۴۵ ثانیه');
    });

    test('minutes drop leftover seconds into the second unit', () {
      expect(formatPracticeDuration(en, 90000), '1m 30s');
      expect(formatPracticeDuration(fa, 90000), '۱ دقیقه و ۳۰ ثانیه');
    });

    test('hours drop leftover minutes into the minute unit', () {
      expect(formatPracticeDuration(en, 7380000), '2h 3m');
      expect(formatPracticeDuration(fa, 7380000), '۲ ساعت و ۳ دقیقه');
    });

    test('a whole hour still prints zero minutes', () {
      expect(formatPracticeDuration(en, 3600000), '1h 0m');
    });

    test('zero and negative durations are clamped to zero', () {
      expect(formatPracticeDuration(en, 0), '0s');
      expect(formatPracticeDuration(en, -5000), '0s');
      expect(formatPracticeDuration(fa, -1), '۰ ثانیه');
    });

    test('sub-second durations report zero seconds, never a negative', () {
      expect(formatPracticeDuration(en, 999), '0s');
    });
  });
}
