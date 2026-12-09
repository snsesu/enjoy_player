/// Learning-progress aggregates computed from real local practice activity.
///
/// The progress board reads the same rows the rest of the app writes —
/// pronunciation recordings, dictation attempts, and vocabulary review audit
/// rows — and reduces them to per-day buckets. Nothing here invents activity:
/// a day with no rows is a zero bar, and every total is a sum over rows that
/// actually exist on the device.
library;

/// Which practice surface produced an activity event.
enum PracticeActivityKind {
  /// A pronunciation / shadow-reading take (`recordings`).
  recording,

  /// A dictation attempt (`dictations`).
  dictation,

  /// One vocabulary SRS review (`vocabulary_reviews`).
  vocabularyReview,
}

/// One practice event read from the library database.
class PracticeActivityEvent {
  const PracticeActivityEvent({
    required this.at,
    required this.kind,
    this.value = 0,
  });

  /// Local wall-clock timestamp of the activity.
  final DateTime at;

  final PracticeActivityKind kind;

  /// Milliseconds for [PracticeActivityKind.recording], accuracy percent
  /// (0–100) for [PracticeActivityKind.dictation], unused for reviews.
  final int value;
}

/// One local calendar day of practice.
class PracticeDay {
  const PracticeDay({
    required this.day,
    this.recordingDurationMs = 0,
    this.recordingCount = 0,
    this.dictationCount = 0,
    this.dictationAccuracySum = 0,
    this.vocabularyReviewCount = 0,
  });

  /// Local midnight of the day this bucket describes.
  final DateTime day;

  final int recordingDurationMs;
  final int recordingCount;
  final int dictationCount;

  /// Sum of dictation accuracy percents on this day, divided by
  /// [dictationCount] for the day's mean.
  final int dictationAccuracySum;
  final int vocabularyReviewCount;

  int get activityCount =>
      recordingCount + dictationCount + vocabularyReviewCount;

  bool get hasActivity => activityCount > 0;

  /// Mean dictation accuracy for this day, or `null` when no dictation was
  /// attempted (an empty day must not report 0% accuracy).
  double? get averageDictationAccuracy =>
      dictationCount == 0 ? null : dictationAccuracySum / dictationCount;

  PracticeDay copyWith({
    int? recordingDurationMs,
    int? recordingCount,
    int? dictationCount,
    int? dictationAccuracySum,
    int? vocabularyReviewCount,
  }) {
    return PracticeDay(
      day: day,
      recordingDurationMs: recordingDurationMs ?? this.recordingDurationMs,
      recordingCount: recordingCount ?? this.recordingCount,
      dictationCount: dictationCount ?? this.dictationCount,
      dictationAccuracySum: dictationAccuracySum ?? this.dictationAccuracySum,
      vocabularyReviewCount:
          vocabularyReviewCount ?? this.vocabularyReviewCount,
    );
  }
}

/// Everything the progress board and its history share, computed once.
class LearningProgressSnapshot {
  const LearningProgressSnapshot({
    required this.days,
    required this.streakDays,
    required this.longestStreakDays,
    required this.totalRecordingDurationMs,
    required this.totalRecordings,
    required this.totalDictations,
    required this.totalVocabularyReviews,
    required this.averageDictationAccuracy,
    required this.activeDayCount,
    required this.firstActivityDay,
  });

  /// Chronological (oldest → newest) buckets covering the chart window, with
  /// zero-activity days filled in so bars line up with calendar days.
  final List<PracticeDay> days;

  /// Consecutive active days ending today (or yesterday when today has no
  /// practice yet — a streak is not broken until a day is missed).
  final int streakDays;

  /// Longest consecutive-active-day run ever recorded on this device.
  final int longestStreakDays;

  final int totalRecordingDurationMs;
  final int totalRecordings;
  final int totalDictations;
  final int totalVocabularyReviews;

  /// Mean dictation accuracy across every attempt, or `null` when the learner
  /// has never finished a dictation.
  final double? averageDictationAccuracy;

  /// Number of distinct local days with any activity.
  final int activeDayCount;

  /// Earliest day with activity, or `null` when there is none.
  final DateTime? firstActivityDay;

  bool get isEmpty =>
      totalRecordings == 0 &&
      totalDictations == 0 &&
      totalVocabularyReviews == 0;

  int get totalActivityCount =>
      totalRecordings + totalDictations + totalVocabularyReviews;

  /// Practice time inside [days] (the chart window).
  int get windowRecordingDurationMs =>
      days.fold(0, (sum, d) => sum + d.recordingDurationMs);

  /// Highest single-day activity count in the window, used to scale the bars.
  int get maxDayActivityCount =>
      days.fold(0, (max, d) => d.activityCount > max ? d.activityCount : max);

  static LearningProgressSnapshot empty({required DateTime now}) {
    final today = dayOf(now);
    return LearningProgressSnapshot(
      days: [
        for (var i = kProgressWindowDays - 1; i >= 0; i--)
          PracticeDay(day: addDays(today, -i)),
      ],
      streakDays: 0,
      longestStreakDays: 0,
      totalRecordingDurationMs: 0,
      totalRecordings: 0,
      totalDictations: 0,
      totalVocabularyReviews: 0,
      averageDictationAccuracy: null,
      activeDayCount: 0,
      firstActivityDay: null,
    );
  }
}

/// Days shown in the activity chart.
const int kProgressWindowDays = 30;

/// Local midnight of [value]'s calendar day.
DateTime dayOf(DateTime value) => DateTime(value.year, value.month, value.day);

/// [day] shifted by [delta] calendar days (Dart normalizes month overflow).
DateTime addDays(DateTime day, int delta) =>
    DateTime(day.year, day.month, day.day + delta);

/// Reduces raw [events] into the snapshot the progress board renders.
///
/// Pure and clock-injected so it is unit-testable without a database.
LearningProgressSnapshot buildLearningProgress({
  required Iterable<PracticeActivityEvent> events,
  required DateTime now,
  int windowDays = kProgressWindowDays,
}) {
  final today = dayOf(now);
  final byDay = <DateTime, PracticeDay>{};

  var totalDurationMs = 0;
  var totalRecordings = 0;
  var totalDictations = 0;
  var totalReviews = 0;
  var accuracySum = 0;
  DateTime? firstActivityDay;

  for (final event in events) {
    final day = dayOf(event.at);
    final current = byDay[day] ?? PracticeDay(day: day);
    switch (event.kind) {
      case PracticeActivityKind.recording:
        totalRecordings += 1;
        totalDurationMs += event.value;
        byDay[day] = current.copyWith(
          recordingCount: current.recordingCount + 1,
          recordingDurationMs: current.recordingDurationMs + event.value,
        );
      case PracticeActivityKind.dictation:
        totalDictations += 1;
        accuracySum += event.value;
        byDay[day] = current.copyWith(
          dictationCount: current.dictationCount + 1,
          dictationAccuracySum: current.dictationAccuracySum + event.value,
        );
      case PracticeActivityKind.vocabularyReview:
        totalReviews += 1;
        byDay[day] = current.copyWith(
          vocabularyReviewCount: current.vocabularyReviewCount + 1,
        );
    }
    if (firstActivityDay == null || day.isBefore(firstActivityDay)) {
      firstActivityDay = day;
    }
  }

  final activeDays =
      byDay.values.where((d) => d.hasActivity).map((d) => d.day).toList()
        ..sort();

  final window = <PracticeDay>[
    for (var i = windowDays - 1; i >= 0; i--)
      byDay[addDays(today, -i)] ?? PracticeDay(day: addDays(today, -i)),
  ];

  return LearningProgressSnapshot(
    days: window,
    streakDays: _currentStreak(activeDays.toSet(), today),
    longestStreakDays: _longestStreak(activeDays),
    totalRecordingDurationMs: totalDurationMs,
    totalRecordings: totalRecordings,
    totalDictations: totalDictations,
    totalVocabularyReviews: totalReviews,
    averageDictationAccuracy: totalDictations == 0
        ? null
        : accuracySum / totalDictations,
    activeDayCount: activeDays.length,
    firstActivityDay: firstActivityDay,
  );
}

/// Consecutive active days ending today, or ending yesterday when today is
/// still empty.
int _currentStreak(Set<DateTime> activeDays, DateTime today) {
  var cursor = activeDays.contains(today) ? today : addDays(today, -1);
  var streak = 0;
  while (activeDays.contains(cursor)) {
    streak += 1;
    cursor = addDays(cursor, -1);
  }
  return streak;
}

/// Longest run of consecutive active days in [sortedDays].
int _longestStreak(List<DateTime> sortedDays) {
  var longest = 0;
  var run = 0;
  DateTime? previous;
  for (final day in sortedDays) {
    if (previous != null && addDays(previous, 1) == day) {
      run += 1;
    } else {
      run = 1;
    }
    if (run > longest) longest = run;
    previous = day;
  }
  return longest;
}
