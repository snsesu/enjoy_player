import 'package:enjoy_player/features/progress/domain/learning_progress.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Fixed clock: the aggregation must be deterministic for a given "now".
  final now = DateTime(2026, 12, 9, 15, 30);
  final today = dayOf(now);

  DateTime daysAgo(int days) => addDays(today, -days);

  PracticeActivityEvent recording(int days, {int ms = 30000}) =>
      PracticeActivityEvent(
        at: addDays(daysAgo(0), -days).add(const Duration(hours: 10)),
        kind: PracticeActivityKind.recording,
        value: ms,
      );

  PracticeActivityEvent dictation(int days, int accuracy) =>
      PracticeActivityEvent(
        at: addDays(daysAgo(0), -days).add(const Duration(hours: 11)),
        kind: PracticeActivityKind.dictation,
        value: accuracy,
      );

  PracticeActivityEvent review(int days) => PracticeActivityEvent(
    at: addDays(daysAgo(0), -days).add(const Duration(hours: 12)),
    kind: PracticeActivityKind.vocabularyReview,
  );

  group('buildLearningProgress', () {
    test('no events is an empty snapshot with a full zero window', () {
      final snapshot = buildLearningProgress(events: const [], now: now);

      expect(snapshot.isEmpty, isTrue);
      expect(snapshot.days, hasLength(kProgressWindowDays));
      expect(snapshot.days.every((d) => !d.hasActivity), isTrue);
      expect(snapshot.days.last.day, today);
      expect(snapshot.days.first.day, daysAgo(kProgressWindowDays - 1));
      expect(snapshot.streakDays, 0);
      expect(snapshot.longestStreakDays, 0);
      expect(snapshot.averageDictationAccuracy, isNull);
      expect(snapshot.activeDayCount, 0);
      expect(snapshot.firstActivityDay, isNull);
    });

    test('sums per-kind totals over every event', () {
      final snapshot = buildLearningProgress(
        events: [
          recording(0, ms: 60000),
          recording(0, ms: 15000),
          recording(3, ms: 45000),
          dictation(1, 80),
          dictation(1, 60),
          review(0),
          review(2),
          review(2),
        ],
        now: now,
      );

      expect(snapshot.totalRecordings, 3);
      expect(snapshot.totalRecordingDurationMs, 120000);
      expect(snapshot.totalDictations, 2);
      expect(snapshot.totalVocabularyReviews, 3);
      expect(snapshot.totalActivityCount, 8);
      expect(snapshot.averageDictationAccuracy, 70);
      expect(snapshot.activeDayCount, 4); // today, -1, -2, -3
    });

    test('buckets a day by all three activity kinds', () {
      final snapshot = buildLearningProgress(
        events: [recording(0), dictation(0, 90), review(0), review(0)],
        now: now,
      );

      final day = snapshot.days.last;
      expect(day.recordingCount, 1);
      expect(day.recordingDurationMs, 30000);
      expect(day.dictationCount, 1);
      expect(day.dictationAccuracySum, 90);
      expect(day.vocabularyReviewCount, 2);
      expect(day.activityCount, 4);
      expect(day.averageDictationAccuracy, 90);
    });

    test('counts consecutive days up to today as the current streak', () {
      final snapshot = buildLearningProgress(
        events: [recording(0), recording(1), recording(2)],
        now: now,
      );

      expect(snapshot.streakDays, 3);
      expect(snapshot.longestStreakDays, 3);
    });

    test('keeps a streak alive when today has no practice yet', () {
      final snapshot = buildLearningProgress(
        events: [recording(1), recording(2), recording(3)],
        now: now,
      );

      expect(snapshot.streakDays, 3);
    });

    test('a missed day resets the current streak', () {
      final snapshot = buildLearningProgress(
        events: [recording(0), recording(2), recording(3), recording(4)],
        now: now,
      );

      expect(snapshot.streakDays, 1);
      expect(snapshot.longestStreakDays, 3);
    });

    test('no activity today or yesterday is a zero streak', () {
      final snapshot = buildLearningProgress(
        events: [recording(2), recording(3)],
        now: now,
      );

      expect(snapshot.streakDays, 0);
      expect(snapshot.longestStreakDays, 2);
    });

    test('keeps the window anchored to today, not to the newest event', () {
      final snapshot = buildLearningProgress(
        events: [recording(0), recording(45)],
        now: now,
      );

      expect(snapshot.days, hasLength(kProgressWindowDays));
      expect(snapshot.days.last.day, today);
      // The 45-day-old take is a total but is outside the chart window.
      expect(snapshot.totalRecordings, 2);
      expect(snapshot.days.every((d) => d.recordingCount <= 1), isTrue);
      expect(
        snapshot.days.fold<int>(0, (sum, d) => sum + d.recordingCount),
        1,
      );
    });

    test('reports the earliest activity day', () {
      final snapshot = buildLearningProgress(
        events: [recording(9), recording(4), review(0)],
        now: now,
      );

      expect(snapshot.firstActivityDay, daysAgo(9));
    });

    test('maxDayActivityCount scales the chart', () {
      final snapshot = buildLearningProgress(
        events: [review(0), review(0), review(0), review(5)],
        now: now,
      );

      expect(snapshot.maxDayActivityCount, 3);
    });
  });

  group('dayOf / addDays', () {
    test('dayOf strips the time of day', () {
      expect(dayOf(DateTime(2026, 3, 7, 23, 59, 59)), DateTime(2026, 3, 7));
    });

    test('addDays crosses month and year boundaries', () {
      expect(addDays(DateTime(2026, 12, 31), 1), DateTime(2027, 1, 1));
      expect(addDays(DateTime(2026, 3, 1), -1), DateTime(2026, 2, 28));
      expect(addDays(DateTime(2026, 1, 1), -1), DateTime(2025, 12, 31));
    });
  });
}
