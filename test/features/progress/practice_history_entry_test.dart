import 'package:enjoy_player/features/progress/domain/practice_history_entry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PracticeHistoryEntry.isMistake', () {
    PracticeHistoryEntry entry(PracticeHistoryKind kind, int value) {
      return PracticeHistoryEntry(
        id: 'id',
        kind: kind,
        at: DateTime(2026, 12, 9, 10),
        value: value,
        label: 'line',
      );
    }

    test('a dictation below 100% is a mistake', () {
      expect(entry(PracticeHistoryKind.dictation, 99).isMistake, isTrue);
      expect(entry(PracticeHistoryKind.dictation, 0).isMistake, isTrue);
    });

    test('a perfect dictation is not a mistake', () {
      expect(entry(PracticeHistoryKind.dictation, 100).isMistake, isFalse);
    });

    test('recordings and reviews are never mistakes', () {
      expect(entry(PracticeHistoryKind.recording, 0).isMistake, isFalse);
      expect(entry(PracticeHistoryKind.recording, 45000).isMistake, isFalse);
      expect(entry(PracticeHistoryKind.vocabularyReview, 0).isMistake, isFalse);
    });
  });
}
