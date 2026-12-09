import 'package:enjoy_player/core/text/bidi_text_direction.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('startsRightToLeft', () {
    test('Persian and Arabic sentences start RTL', () {
      expect(startsRightToLeft('سلام، حال شما چطور است؟'), isTrue);
      expect(startsRightToLeft('کتابخانه'), isTrue);
      expect(startsRightToLeft('مرحبا'), isTrue);
    });

    test('English content stays LTR even with Latin punctuation', () {
      expect(startsRightToLeft('This schedule feels too tight.'), isFalse);
      expect(startsRightToLeft('(parenthetical)'), isFalse);
      expect(startsRightToLeft('...leading ellipsis then text'), isFalse);
    });

    test('CJK content is LTR', () {
      expect(startsRightToLeft('这个排期太紧了'), isFalse);
      expect(startsRightToLeft('日本語'), isFalse);
      expect(startsRightToLeft('한국어'), isFalse);
    });

    test('neutral-only strings default to LTR', () {
      expect(startsRightToLeft(null), isFalse);
      expect(startsRightToLeft(''), isFalse);
      expect(startsRightToLeft('1234'), isFalse);
      expect(startsRightToLeft('۱۴۰۲'), isFalse, reason: 'Persian digits are neutral');
      expect(startsRightToLeft('...'), isFalse);
      expect(startsRightToLeft('— 5'), isFalse);
    });

    test('first strong character wins', () {
      expect(startsRightToLeft('۱۲ سلام'), isTrue);
      expect(startsRightToLeft('۱۲ hello'), isFalse);
      expect(startsRightToLeft('«سلام»'), isTrue);
      expect(startsRightToLeft('"hello"'), isFalse);
    });

    test('mixed Latin then Persian still resolves by first strong rune', () {
      expect(startsRightToLeft('Enjoy Player — بازیکن'), isFalse);
      expect(startsRightToLeft('بازیکن Enjoy'), isTrue);
    });
  });

  group('contentTextDirection', () {
    test('maps to TextDirection', () {
      expect(contentTextDirection('کتاب'), TextDirection.rtl);
      expect(contentTextDirection('book'), TextDirection.ltr);
      expect(contentTextDirection(null), TextDirection.ltr);
    });
  });

  group('contentDirectionality', () {
    testWidgets('overrides the ambient interface direction', (tester) async {
      late TextDirection resolved;
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.rtl,
          child: contentDirectionality(
            text: 'An English example sentence.',
            child: Builder(
              builder: (context) {
                resolved = Directionality.of(context);
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );
      expect(resolved, TextDirection.ltr);
    });

    testWidgets('keeps Persian content RTL inside an LTR interface', (
      tester,
    ) async {
      late TextDirection resolved;
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: contentDirectionality(
            text: 'یک جمله فارسی',
            child: Builder(
              builder: (context) {
                resolved = Directionality.of(context);
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );
      expect(resolved, TextDirection.rtl);
    });
  });
}
